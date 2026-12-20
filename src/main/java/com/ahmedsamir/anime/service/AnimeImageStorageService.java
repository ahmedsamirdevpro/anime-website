package com.ahmedsamir.anime.service;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import javax.imageio.ImageIO;
import javax.imageio.ImageReader;
import javax.imageio.stream.ImageInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Iterator;
import java.util.Locale;
import java.util.UUID;

@Service
public class AnimeImageStorageService {

    private static final Path UPLOAD_DIRECTORY = Paths.get("/var/lib/tomcat10/anime-uploads");

    private static final long MAX_FILE_SIZE = 50L * 1024 * 1024;

    private static final long MAX_IMAGE_PIXELS = 400_000_000L;

    public String store(MultipartFile file) throws IOException {

        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("Please select an image.");
        }

        if (file.getSize() > MAX_FILE_SIZE) {
            throw new IllegalArgumentException("Image size must not exceed 5 MB.");
        }

        String extension = detectImageExtension(file);

        Files.createDirectories(UPLOAD_DIRECTORY);

        String filename = UUID.randomUUID() + extension;

        Path destination = UPLOAD_DIRECTORY.resolve(filename).normalize();

        if (!destination.getParent().equals(UPLOAD_DIRECTORY)) {
            throw new IllegalArgumentException("Invalid image destination.");
        }

        file.transferTo(destination.toFile());
        return "/uploads/" + filename;
    }

    private String detectImageExtension(MultipartFile file) throws IOException {

        try (
                InputStream input = file.getInputStream();
                ImageInputStream imageInput = ImageIO.createImageInputStream(input)
        ) {
            if (imageInput == null) {
                throw new IllegalArgumentException("The uploaded file is not a valid image.");
            }

            Iterator<ImageReader> readers = ImageIO.getImageReaders(imageInput);

            if (!readers.hasNext()) {throw new IllegalArgumentException("Only PNG, JPEG, and GIF images are supported.");
            }

            ImageReader reader = readers.next();

            try {
                reader.setInput(imageInput, true, true);

                int width = reader.getWidth(0);
                int height = reader.getHeight(0);

                if (width <= 0 || height <= 0 || (long) width * height > MAX_IMAGE_PIXELS) {

                    throw new IllegalArgumentException("Image dimensions are invalid or too large.");
                }

                String format = reader.getFormatName().toLowerCase(Locale.ROOT);

                return switch (format) {
                    case "png" -> ".png";
                    case "jpeg", "jpg" -> ".jpg";
                    case "gif" -> ".gif";
                    default -> throw new IllegalArgumentException("Only PNG, JPEG, and GIF images are supported.");
                };

            } finally {
                reader.dispose();
            }
        }
    }
}