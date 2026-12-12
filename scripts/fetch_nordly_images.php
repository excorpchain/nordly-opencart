<?php
declare(strict_types=1);

$outputDir = '/var/www/html/image/catalog/nordly';
$sourcesJsonPath = '/tmp/image_sources.json';

if (!is_dir($outputDir) && !mkdir($outputDir, 0775, true)) {
    fwrite(STDERR, "Cannot create directory: $outputDir\n");
    exit(1);
}

function saveResizedJpeg(string $rawBytes, string $destPath, int $targetW, int $targetH, int $minSrcW, int $minSrcH, bool $requireLandscape = false): ?array {
    $img = @imagecreatefromstring($rawBytes);
    if (!$img) {
        return null;
    }

    $srcW = imagesx($img);
    $srcH = imagesy($img);

    if ($srcW < $minSrcW || $srcH < $minSrcH || ($requireLandscape && $srcW < $srcH)) {
        imagedestroy($img);
        return null;
    }

    $ratio = $srcW / max(1, $srcH);
    if (!$requireLandscape && ($ratio < 0.45 || $ratio > 2.4)) {
        imagedestroy($img);
        return null;
    }

    $targetRatio = $targetW / $targetH;
    if ($ratio > $targetRatio) {
        $cropH = $srcH;
        $cropW = (int)round($srcH * $targetRatio);
        $cropX = (int)round(($srcW - $cropW) / 2);
        $cropY = 0;
    } else {
        $cropW = $srcW;
        $cropH = (int)round($srcW / $targetRatio);
        $cropX = 0;
        $cropY = (int)round(($srcH - $cropH) / 2);
    }

    $dst = imagecreatetruecolor($targetW, $targetH);
    $bg = imagecolorallocate($dst, 245, 242, 236);
    imagefill($dst, 0, 0, $bg);
    imagecopyresampled($dst, $img, 0, 0, $cropX, $cropY, $targetW, $targetH, $cropW, $cropH);
    imagedestroy($img);

    $ok = imagejpeg($dst, $destPath, 84);
    imagedestroy($dst);

    if (!$ok || !is_file($destPath) || filesize($destPath) < 5000) {
        @unlink($destPath);
        return null;
    }

    return [
        'src_w' => $srcW,
        'src_h' => $srcH,
        'dst_w' => $targetW,
        'dst_h' => $targetH,
        'bytes' => filesize($destPath),
    ];
}

function httpGet(string $url, int $timeout = 20): ?string {
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_FOLLOWLOCATION => true,
        CURLOPT_MAXREDIRS      => 5,
        CURLOPT_TIMEOUT        => $timeout,
        CURLOPT_CONNECTTIMEOUT => 10,
        CURLOPT_USERAGENT      => 'NordlyStore/1.0 (+http://localhost:8080)',
        CURLOPT_SSL_VERIFYPEER => true,
    ]);
    $body = curl_exec($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    return ($body !== false && $code >= 200 && $code < 300) ? $body : null;
}

function isBadTitle(string $title): bool {
    $t = mb_strtolower($title);
    $badWords = [
        'pizza', 'fried', 'chicken', 'egg', 'salad', 'soup', 'steak', 'cookie', 'dumpling', 'sushi', 'noodle',
        'monroe', 'bonsoni', 'bear', 'lung', 'traffic', 'portrait', 'selfie', 'dog', 'cat ', 'kitten', 'puppy',
        'street', 'traffic', 'museum', 'ancient', 'bc', 'sold:', 'palazzo', 'versace', 'horrors', 'eagle',
        'bicycle', 'car ', 'train', 'church', 'ruins', 'graffiti', 'signage', 'neon', 'restaurant',
    ];
    foreach ($badWords as $w) {
        if (str_contains($t, $w)) {
            return true;
        }
    }
    return false;
}

$keepFiles = ['cat-dekor.jpg', 'cat-hranenie.jpg', 'luna.jpg', 'dome.jpg', 'cloud-2.jpg', 'shelf.jpg', 'tray.jpg'];
foreach (glob("$outputDir/*.jpg") ?: [] as $existing) {
    $base = basename($existing);
    if (!in_array($base, $keepFiles, true)) {
        @unlink($existing);
    }
}

$sources = [];
$usedIds = [];
$usedUrls = [];

if (is_file($sourcesJsonPath)) {
    $prev = json_decode((string)file_get_contents($sourcesJsonPath), true);
    if (is_array($prev)) {
        foreach ($keepFiles as $kf) {
            if (isset($prev[$kf])) {
                $v = $prev[$kf];
                if (($v['source'] ?? '') === 'ai-generated-local') {
                    $v['source'] = 'local';
                }
                if (($v['license'] ?? '') === 'local-generated') {
                    $v['license'] = 'local';
                }
                $sources[$kf] = $v;
                if (!empty($v['id'])) {
                    $usedIds[(string)$v['id']] = true;
                }
                if (!empty($v['url'])) {
                    $usedUrls[(string)$v['url']] = true;
                }
            }
        }
    }
}

$targets = [
    'hero-nordly.jpg' => ['w' => 1600, 'h' => 900, 'min_w' => 1000, 'min_h' => 550, 'landscape' => true, 'queries' => ['scandinavian interior', 'living room sofa', 'minimalist room']],
    'cat-kuhnya.jpg' => ['w' => 800, 'h' => 600, 'min_w' => 500, 'min_h' => 400, 'landscape' => true, 'queries' => ['ceramic tableware', 'kitchen ceramic', 'dining table']],
    'cat-tekstil.jpg' => ['w' => 800, 'h' => 600, 'min_w' => 500, 'min_h' => 400, 'landscape' => true, 'queries' => ['linen fabric', 'folded towel', 'bedroom linen']],
    'cat-osveshchenie.jpg' => ['w' => 800, 'h' => 600, 'min_w' => 500, 'min_h' => 400, 'landscape' => true, 'queries' => ['table lamp', 'interior lamp', 'warm lamp']],

    'luna-2.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic vase', 'flower vase']],
    'wood.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['candle jar', 'candle glass', 'candle']],
    'soft.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['throw pillow', 'sofa cushion', 'pillow']],
    'minimal.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['wall clock', 'modern clock']],
    'travertine.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['serving tray', 'marble tray', 'stone tray']],
    'horizon.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['framed picture', 'wall frame', 'canvas wall']],
    'arch.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic figurine', 'modern sculpture', 'white ceramic']],
    'pillar.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['candle holder', 'candlestick']],

    'mug.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic mug', 'coffee mug']],
    'stone.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic plate', 'white plate']],
    'stone-2.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['dinner plate', 'dishes table']],
    'oak.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['cutting board', 'wooden board']],
    'kyoto.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic teapot', 'tea pot']],
    'seal.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['glass jar', 'storage jar']],
    'bowl.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic bowl', 'wooden bowl']],
    'pure.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['glass pitcher', 'glass carafe']],
    'butter.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['ceramic dish', 'porcelain bowl']],

    'cloud.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['knit blanket', 'wool blanket', 'blanket']],
    'linen.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['bath towel', 'white towel', 'towels']],
    'calm.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['bedding', 'hotel bed', 'linen bed']],
    'table.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['linen napkin', 'tablecloth', 'table setting']],
    'dune.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['quilt', 'bedspread', 'bedroom']],
    'waffle.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['kitchen towel', 'cotton cloth', 'linen fabric']],

    'nora.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['bedside lamp', 'desk lamp', 'table lamp']],
    'nora-2.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['modern lamp', 'lamp shade']],
    'glow.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['night light', 'glass lamp', 'bedside light']],
    'line.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['floor lamp', 'standing lamp', 'living room lamp']],
    'warm-light.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['fairy lights', 'string lights', 'warm lights']],

    'grid.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['desk organizer', 'wooden desk', 'office desk']],
    'wave.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['woven basket', 'wicker basket', 'basket']],
    'box.jpg' => ['w' => 800, 'h' => 800, 'min_w' => 500, 'min_h' => 400, 'landscape' => false, 'queries' => ['wooden box', 'storage basket', 'organizer']],
];

$sourceTiers = [
    'source=stocksnap,wordpress,rawpixel',
    'license=cc0,pdm,by,by-sa',
];
$preferredSources = ['stocksnap', 'rawpixel', 'wordpress', 'wikimedia', 'flickr'];

foreach ($targets as $filename => $spec) {
    $destPath = "$outputDir/$filename";
    if (is_file($destPath) && filesize($destPath) > 5000) {
        continue;
    }

    $saved = false;
    foreach ($sourceTiers as $tierParam) {
        foreach ($spec['queries'] as $q) {
            $apiUrl = 'https://api.openverse.org/v1/images/?q=' . urlencode($q) . '&' . $tierParam . '&page_size=20';
            $json = httpGet($apiUrl, 15);
            usleep(180000);
            if (!$json) {
                continue;
            }
            $payload = json_decode($json, true);
            if (empty($payload['results']) || !is_array($payload['results'])) {
                continue;
            }

            $results = $payload['results'];
            usort($results, static function ($a, $b) use ($preferredSources) {
                $pa = array_search($a['source'] ?? '', $preferredSources, true);
                $pb = array_search($b['source'] ?? '', $preferredSources, true);
                return ($pa === false ? 99 : $pa) <=> ($pb === false ? 99 : $pb);
            });

            foreach ($results as $item) {
                $id = (string)($item['id'] ?? '');
                $url = (string)($item['url'] ?? '');
                $title = (string)($item['title'] ?? '');
                if (!$id || !$url || isset($usedIds[$id]) || isset($usedUrls[$url]) || isBadTitle($title)) {
                    continue;
                }
                $w = (int)($item['width'] ?? 0);
                $h = (int)($item['height'] ?? 0);
                if (($w > 0 && $w < $spec['min_w']) || ($h > 0 && $h < $spec['min_h'])) {
                    continue;
                }
                if ($spec['landscape'] && $w > 0 && $h > 0 && $w < $h) {
                    continue;
                }

                $raw = httpGet($url, 20);
                if (!$raw && !empty($item['thumbnail'])) {
                    $raw = httpGet((string)$item['thumbnail'], 15);
                }
                if (!$raw) {
                    continue;
                }

                $meta = saveResizedJpeg($raw, $destPath, $spec['w'], $spec['h'], $spec['min_w'], $spec['min_h'], $spec['landscape']);
                if ($meta) {
                    $usedIds[$id] = true;
                    $usedUrls[$url] = true;
                    $sources[$filename] = [
                        'id' => $id,
                        'query' => $q,
                        'title' => $title,
                        'source' => $item['source'] ?? '',
                        'license' => $item['license'] ?? '',
                        'creator' => $item['creator'] ?? '',
                        'url' => $url,
                        'meta' => $meta,
                    ];
                    echo "OK [{$item['source']}/{$item['license']}] $filename ($title)\n";
                    $saved = true;
                    break;
                }
            }
            if ($saved) {
                break;
            }
        }
        if ($saved) {
            break;
        }
    }

    if (!$saved) {
        fwrite(STDERR, "FAILED: $filename\n");
    }
}

file_put_contents($sourcesJsonPath, json_encode($sources, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
echo "Total images: " . count(glob("$outputDir/*.jpg")) . "\n";
