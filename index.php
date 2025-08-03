<?php

// To use this code, you must have the AWS SDK for PHP installed.
// You can install it via Composer:
// composer require aws/aws-sdk-php

// A security note: DO NOT hardcode your AWS credentials in production code.
// Use environment variables or IAM roles for a more secure approach.
// These placeholders are for demonstration purposes only.
$awsCredentials = [
    'key'    => 'AKIAUCXWFR3Z5Y4CE2D4',
    'secret' => 'Xa3psoKn6wsZR2D/kF6VUqKrqDUD2LnBo6e4QANL',
];

$bucketName = 'richardfrancis.info';
$awsRegion = 'eu-central-1'; // Change this to your bucket's region

// Set up an array to define the folders and their corresponding file extensions.
$foldersToScan = [
    ['title' => 'Python Notebooks (.ipynb)', 'prefix' => 'MyPython/', 'extension' => '.ipynb'],
    ['title' => 'HTML Files (.html)', 'prefix' => 'py_html/', 'extension' => '.html'],
    ['title' => 'BigData PDFs (.pdf)', 'prefix' => 'BigData/', 'extension' => '.pdf'],
    ['title' => 'JSON-LD Files (.json)', 'prefix' => 'JSON-LD/', 'extension' => '.json'],
];

// Use Composer's autoloader to load the SDK.
require 'vendor/autoload.php';

use Aws\S3\S3Client;
use Aws\Exception\AwsException;

// Initialize the S3 client.
$s3Client = new S3Client([
    'version' => 'latest',
    'region'  => $awsRegion,
    'credentials' => $awsCredentials
]);

// This array will hold the final list of files organized by folder.
$foundFiles = [];

// Loop through the folders and get the file lists from S3.
foreach ($foldersToScan as $folder) {
    $title = $folder['title'];
    $prefix = $folder['prefix'];
    $extension = $folder['extension'];
    $foundFiles[$title] = []; // Initialize an empty array for this folder.

    try {
        // List objects in the specified bucket and prefix.
        $objects = $s3Client->listObjectsV2([
            'Bucket' => $bucketName,
            'Prefix' => $prefix,
        ]);

        // Check if any objects were returned.
        if (isset($objects['Contents'])) {
            foreach ($objects['Contents'] as $object) {
                // Get the file key and check if it has the correct extension.
                $key = $object['Key'];
                // Use str_ends_with for a simple and efficient check.
                if (str_ends_with(strtolower($key), strtolower($extension))) {
                    // Generate a publicly accessible URL for the object.
                    // Note: This assumes the objects have public read access.
                    // If not, you'll need to generate a pre-signed URL.
                    $url = $s3Client->getObjectUrl($bucketName, $key);
                    $foundFiles[$title][] = ['key' => $key, 'url' => $url];
                }
            }
        }
    } catch (AwsException $e) {
        // Log the error to the console.
        error_log("Error listing objects from S3: " . $e->getMessage());
        // In a real application, you might want to show a user-friendly error message.
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>S3 Bucket Contents</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            color: #333;
            margin: 20px;
            padding: 0;
        }
        .container {
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            padding: 20px 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        h1, h2 {
            color: #007BFF;
            text-align: center;
        }
        .file-list-section {
            margin-bottom: 30px;
        }
        ul {
            list-style-type: none;
            padding: 0;
            margin: 0;
        }
        li {
            background-color: #eee;
            margin: 10px 0;
            padding: 12px;
            border-radius: 4px;
            box-shadow: inset 0 1px 3px rgba(0,0,0,0.1);
        }
        li:hover {
            background-color: #e0e0e0;
        }
        a {
            color: #007BFF;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="container">
        <h1>Files from S3 Bucket</h1>
        <p>This page dynamically lists files from the `richardfrancis.info` S3 bucket, filtered by folder and file type.</p>

        <?php foreach ($foundFiles as $title => $files): ?>
            <div class="file-list-section">
                <h2><?php echo htmlspecialchars($title); ?></h2>
                <?php if (count($files) > 0): ?>
                    <ul>
                        <?php foreach ($files as $file): ?>
                            <li><a href="<?php echo htmlspecialchars($file['url']); ?>" target="_blank"><?php echo htmlspecialchars(basename($file['key'])); ?></a></li>
                        <?php endforeach; ?>
                    </ul>
                <?php else: ?>
                    <p>No files found in this category.</p>
                <?php endif; ?>
            </div>
        <?php endforeach; ?>

    </div>

</body>
</html>
