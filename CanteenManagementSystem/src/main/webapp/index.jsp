<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodieHub - Modern Canteen Management System</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="homepage">
    <!-- Navigation Header -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-brand">
                <i class="fas fa-utensils"></i>
                <span>FoodieHub</span>
            </div>
            <div class="nav-menu">
                <a href="#features" class="nav-link">Features</a>
                <a href="#about" class="nav-link">About</a>
                <a href="#contact" class="nav-link">Contact</a>
            </div>
            <div class="nav-auth">
                <a href="LoginServlet" class="btn btn-outline">Login</a>
                <a href="RegisterServlet" class="btn btn-primary">Register</a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-container">
            <div class="hero-content">
                <h1 class="hero-title">Welcome to <span class="gradient-text">FoodieHub</span></h1>
                <p class="hero-subtitle">The Ultimate Modern Canteen Management System</p>
                <p class="hero-description">
                    Streamline your canteen operations with our cutting-edge digital platform. 
                    Order food seamlessly, manage inventory efficiently, and enhance customer satisfaction.
                </p>
                <div class="hero-buttons">
                    <a href="RegisterServlet" class="btn btn-primary btn-large">
                        <i class="fas fa-user-plus"></i> Get Started
                    </a>
                    <a href="LoginServlet" class="btn btn-secondary btn-large">
                        <i class="fas fa-sign-in-alt"></i> Login
                    </a>
                </div>
            </div>
            <div class="hero-media">
                <div class="hero-image">
                    <div class="image-placeholder">
                        <i class="fas fa-pizza-slice"></i>
                        <p>Delicious Food Awaits</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Floating Cards Animation -->
        <div class="floating-cards">
            <div class="floating-card card-1">
                <i class="fas fa-hamburger"></i>
            </div>
            <div class="floating-card card-2">
                <i class="fas fa-coffee"></i>
            </div>
            <div class="floating-card card-3">
                <i class="fas fa-ice-cream"></i>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="features">
        <div class="container">
            <h2 class="section-title">Why Choose FoodieHub?</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <h3>Easy Ordering</h3>
                    <p>Browse menu, select items, and place orders with just a few clicks. Quick and intuitive interface.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Real-time Management</h3>
                    <p>Track orders, manage inventory, and monitor sales with live dashboard and analytics.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h3>Secure & Reliable</h3>
                    <p>Advanced security measures ensure your data is safe and transactions are protected.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>User Friendly</h3>
                    <p>Designed for both customers and administrators with intuitive interfaces and smooth workflows.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Video Demo Section -->
    <section class="demo-section">
        <div class="container">
            <h2 class="section-title">See It In Action</h2>
            <div class="demo-container">
                <div class="video-placeholder">
                    <div class="play-button">
                        <i class="fas fa-play"></i>
                    </div>
                    <p>Canteen Management Demo Video</p>
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about">
        <div class="container">
            <div class="about-content">
                <div class="about-text">
                    <h2 class="section-title">About FoodieHub</h2>
                    <p>
                        FoodieHub revolutionizes canteen management with modern technology and user-centric design. 
                        Our platform serves educational institutions, corporate cafeterias, and food courts worldwide.
                    </p>
                    <div class="stats-grid">
                        <div class="stat-item">
                            <span class="stat-number">1000+</span>
                            <span class="stat-label">Happy Users</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-number">50+</span>
                            <span class="stat-label">Canteens Managed</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-number">99.9%</span>
                            <span class="stat-label">Uptime</span>
                        </div>
                    </div>
                </div>
                <div class="about-image">
                    <div class="image-placeholder">
                        <i class="fas fa-building"></i>
                        <p>Modern Canteen</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <div class="footer-brand">
                        <i class="fas fa-utensils"></i>
                        <span>FoodieHub</span>
                    </div>
                    <p>Making canteen management simple, efficient, and delightful.</p>
                </div>
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="LoginServlet">Login</a></li>
                        <li><a href="RegisterServlet">Register</a></li>
                        <li><a href="#features">Features</a></li>
                        <li><a href="#about">About</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Contact Info</h4>
                    <ul>
                        <li><i class="fas fa-envelope"></i> info@foodiehub.com</li>
                        <li><i class="fas fa-phone"></i> +91 82173 72520</li>
                        <li><i class="fas fa-map-marker-alt"></i> India</li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Follow Us</h4>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 FoodieHub. All rights reserved. | Made with ❤️ for better canteen management</p>
            </div>
        </div>
    </footer>

    <script>
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                document.querySelector(this.getAttribute('href')).scrollIntoView({
                    behavior: 'smooth'
                });
            });
        });

        // Add scroll effect to navbar
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
    </script>
</body>
</html>
