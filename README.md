# Minimalist Static Portfolio Website

This project is a minimalist, single-page, responsive portfolio website built with HTML, CSS, and JavaScript. It is designed to be served as a static site and can be easily deployed using Docker.

## Project Structure

```
.
├── Dockerfile
├── index.html
├── css
│   └── style.css
├── js
│   └── script.js
└── README.md
```

## How to Run

### Prerequisites

*   [Docker](https://www.docker.com/get-started) must be installed on your machine.

### Steps

1.  **Build the Docker image:**

    Open your terminal and navigate to the root directory of this project. Run the following command to build the Docker image:

    ```sh
    docker build -t portfolio-website .
    ```

2.  **Run the Docker container:**

    After the image is built, run the following command to start the container:

    ```sh
    docker run -d -p 8080:80 portfolio-website
    ```

3.  **View the website:**

    Open your web browser and navigate to [http://localhost:8080](http://localhost:8080). You should see your portfolio website.

## Customization

*   **Content:** Edit the `index.html` file to change the text, add or remove sections, and update your personal information.
*   **Styling:** Modify the `css/style.css` file to change the colors, fonts, layout, and other visual aspects of the site.
*   **Functionality:** The `js/script.js` file contains basic JavaScript for the responsive navigation menu. You can add more functionality here if needed.
