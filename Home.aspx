<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>AIT Exam Portal</title> <!-- Updated title tag -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Animate.css for animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            overflow-x: hidden; /* Prevent horizontal scroll from animations */
            background-color: #f8fafc; /* Lighter background */
        }

        /* Hero Section Wave */
        .wave {
            position: relative;
            height: 180px; /* Slightly taller wave */
            background: linear-gradient(135deg, #4f46e5, #6d28d9);
            border-bottom-left-radius: 60% 30%; /* More pronounced curve */
            border-bottom-right-radius: 60% 30%;
            box-shadow: inset 0 -15px 30px rgba(0,0,0,0.15); /* Deeper inner shadow */
        }

        /* Section Heading Animation */
        .section-heading {
            font-size: 3rem; /* Larger heading */
            font-weight: 900; /* Extra bold */
            text-align: center;
            margin-bottom: 4rem; /* More space */
            color: #1f2937; /* Darker gray for contrast */
            text-shadow: 3px 3px 6px rgba(0, 0, 0, 0.15); /* Stronger shadow */
            position: relative;
            display: inline-block; /* For centering and animation */
            padding-bottom: 0.5rem;
        }
        .section-heading::after {
            content: '';
            position: absolute;
            left: 50%;
            bottom: 0;
            transform: translateX(-50%);
            width: 80px;
            height: 6px;
            background: linear-gradient(90deg, #6d28d9, #4f46e5);
            border-radius: 3px;
            animation: underline-grow 1.5s ease-out forwards;
        }
        @keyframes underline-grow {
            0% { width: 0; }
            100% { width: 80px; }
        }

        /* Card Base Styles */
        .info-card {
            background-color: #ffffff;
            padding: 2rem; /* More padding */
            border-radius: 1.25rem; /* More rounded */
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1), 0 8px 15px rgba(0, 0, 0, 0.08); /* Stronger shadow */
            transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1); /* Smoother transition */
            border-top: 6px solid; /* Thicker top border */
            position: relative;
            overflow: hidden;
            perspective: 1000px; /* For 3D transforms */
            z-index: 1;
        }
        .info-card:hover {
            transform: translateY(-10px) rotateX(2deg) rotateY(2deg); /* More pronounced 3D lift and tilt */
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.25), 0 12px 25px rgba(0, 0, 0, 0.15); /* Even deeper shadow */
            z-index: 2; /* Bring to front on hover */
        }
        .info-card::before {
            content: '';
            position: absolute;
            top: -20%;
            left: -20%;
            width: 140%;
            height: 140%;
            background: radial-gradient(circle at 50% 50%, rgba(255,255,255,0.08) 0%, rgba(255,255,255,0) 70%);
            border-radius: 50%;
            transition: transform 0.5s ease-out, opacity 0.5s ease-out;
            pointer-events: none;
            z-index: 0;
            opacity: 0;
        }
        .info-card:hover::before {
            transform: scale(1.5);
            opacity: 1;
        }

        /* Icon animations within cards */
        .info-card .fas {
            transition: transform 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
        }
        .info-card:hover .fas {
            transform: scale(1.2) rotate(5deg);
        }

        /* Testimonial Card */
        .testimonial-card {
            background-color: #ffffff;
            padding: 2.5rem;
            border-radius: 1.5rem;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
            transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            border: 2px solid #e2e8f0;
            position: relative;
            overflow: hidden;
        }
        .testimonial-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.18);
            border-color: #6366f1; /* indigo-500 */
        }
        .testimonial-card::before {
            content: '“';
            position: absolute;
            top: 1rem;
            left: 1rem;
            font-size: 8rem;
            color: rgba(203, 213, 224, 0.5); /* slate-300 with opacity */
            z-index: 0;
            line-height: 1;
            font-family: serif;
        }
        .testimonial-card .testimonial-quote {
            position: relative;
            z-index: 1;
        }

        /* Exam Portal Section */
        .exam-portal-section {
            background: linear-gradient(45deg, #1e3a8a, #1d4ed8); /* Deeper blue gradient */
            color: white;
            border-radius: 2rem; /* More rounded */
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4); /* Stronger shadow */
            position: relative;
            overflow: hidden;
            padding: 5rem 2rem; /* More padding */
            transform: skewY(-2deg); /* Subtle skew effect */
            margin-top: 4rem;
            margin-bottom: 4rem;
        }
        .exam-portal-section > div { /* Target the content inside to un-skew */
            transform: skewY(2deg);
        }
        .exam-portal-section::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle at 50% 50%, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 70%);
            animation: rotate-light 25s linear infinite; /* Slower rotation */
            opacity: 0.6;
            pointer-events: none;
            z-index: 0;
        }
        @keyframes rotate-light {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .exam-portal-button {
            background: linear-gradient(90deg, #06b6d4, #3b82f6); /* Cyan to blue gradient */
            color: white;
            padding: 1.5rem 4rem; /* Larger button */
            border-radius: 9999px;
            font-weight: 900; /* Extra bold */
            font-size: 1.5rem; /* Larger text */
            transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
            box-shadow: 0 15px 30px rgba(6, 182, 212, 0.5); /* Stronger shadow */
            border: none;
            cursor: pointer;
            position: relative;
            z-index: 1;
        }

        .exam-portal-button:hover {
            transform: translateY(-8px) scale(1.07); /* More pronounced lift and scale */
            box-shadow: 0 20px 40px rgba(6, 182, 212, 0.8); /* Even deeper shadow */
            filter: brightness(1.2);
        }

        /* Gallery Image Hover */
        .gallery-img {
            object-fit: cover;
            width: 100%;
            height: 200px;
            border-radius: 0.75rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease, filter 0.3s ease;
        }
        .gallery-img:hover {
            transform: scale(1.08) rotate(2deg); /* More dynamic hover */
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.25);
            filter: brightness(1.1); /* Slight brightness increase */
        }

        /* Header navigation hover */
        /* Removed custom header nav a styles as new Tailwind classes will handle this */

        /* Enhanced Enroll Now Button */
        .enroll-now-button {
            background: linear-gradient(45deg, #f97316, #ef4444); /* Orange to Red gradient */
            color: white;
            padding: 1.75rem 4.5rem; /* Even larger button */
            border-radius: 9999px; /* Fully rounded */
            font-weight: 900; /* Extra bold */
            font-size: 1.75rem; /* Larger text */
            transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
            box-shadow: 0 20px 40px rgba(249, 115, 22, 0.5); /* Stronger shadow with orange tint */
            border: none;
            cursor: pointer;
            position: relative;
            z-index: 1;
            text-transform: uppercase; /* Uppercase text */
            letter-spacing: 0.05em; /* Slight letter spacing */
        }

        .enroll-now-button:hover {
            transform: translateY(-10px) scale(1.08); /* More dramatic lift and scale */
            box-shadow: 0 30px 60px rgba(249, 115, 22, 0.7); /* Even deeper shadow */
            filter: brightness(1.15); /* Brighter on hover */
        }

        /* Custom header styles */
        .header-gradient {
            background: linear-gradient(to right, #4c1d95, #6d28d9, #8b5cf6); /* Deeper purple to lighter purple gradient */
        }

        .nav-link {
            position: relative;
            display: inline-block;
            padding: 0.75rem 1rem; /* More padding for links */
            border-radius: 0.75rem; /* Rounded background */
            transition: background-color 0.3s ease, transform 0.2s ease;
            font-weight: 600; /* Slightly bolder text */
            color: white; /* Ensure text is white */
        }

        .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.15); /* More visible background on hover */
            transform: translateY(-2px); /* Subtle lift on hover */
        }

        .nav-link::after {
            content: '';
            position: absolute;
            bottom: 0.25rem; /* Adjust position */
            left: 50%;
            transform: translateX(-50%);
            width: 0; /* Start with no width */
            height: 3px;
            background-color: #facc15; /* yellow-400 */
            border-radius: 1.5px;
            transition: width 0.3s ease-out;
        }

        .nav-link:hover::after {
            width: 70%; /* Grow to 70% width on hover */
        }

        /* Mobile menu button animation */
        .hamburger-icon {
            display: none; /* Hidden by default on desktop */
            cursor: pointer;
            flex-direction: column;
            justify-content: space-between;
            width: 30px;
            height: 20px;
            position: relative;
            z-index: 60; /* Above navigation */
        }

        .hamburger-icon span {
            display: block;
            width: 100%;
            height: 3px;
            background-color: white;
            border-radius: 2px;
            transition: all 0.3s ease-in-out;
        }

        .hamburger-icon.open span:nth-child(1) {
            transform: rotate(45deg) translate(5px, 5px);
        }
        .hamburger-icon.open span:nth-child(2) {
            opacity: 0;
        }
        .hamburger-icon.open span:nth-child(3) {
            transform: rotate(-45deg) translate(5px, -5px);
        }

        /* Mobile navigation overlay */
        .mobile-nav-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.9);
            z-index: 55;
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            visibility: hidden;
            transition: opacity 0.3s ease, visibility 0.3s ease;
        }

        .mobile-nav-overlay.open {
            opacity: 1;
            visibility: visible;
        }

        .mobile-nav-overlay nav {
            flex-direction: column;
            text-align: center;
        }

        .mobile-nav-overlay nav a {
            font-size: 2rem;
            padding: 1rem 0;
            color: white;
            transition: color 0.2s ease;
        }

        .mobile-nav-overlay nav a:hover {
            color: #facc15; /* yellow-400 */
        }

        /* Responsive adjustments for mobile menu */
        @media (max-width: 639px) { /* sm breakpoint */
            .hamburger-icon {
                display: flex;
            }
            header nav {
                display: none; /* Hide desktop nav by default on mobile */
            }
            header .container {
                flex-direction: row; /* Keep logo and hamburger on one line */
                justify-content: space-between;
            }
        }

    </style>
</head>
<body class="bg-gray-50 text-gray-800">
    <!-- Header -->
    <header class="header-gradient p-5 text-white shadow-2xl sticky top-0 z-50 border-b-4 border-yellow-400">
        <div class="container mx-auto flex justify-between items-center">
            <!-- Logo/Title -->
            <div class="flex items-center">
                <i class="fas fa-graduation-cap text-5xl text-yellow-300 mr-4 animate__animated animate__swing animate__infinite"></i>
                <h1 class="text-4xl font-extrabold animate__animated animate__fadeInLeft">AIT Exam Portal</h1>
            </div>

            <!-- Desktop Navigation -->
            <nav class="hidden sm:flex space-x-2 lg:space-x-6 text-lg animate__animated animate__fadeInRight">
                <a href="Default.aspx" class="nav-link">Home</a>
                <a href="AboutUs.aspx" class="nav-link">About Us</a>
                <a href="NewStudentReg.aspx" class="nav-link">Student Registration</a>
                <a href="Login.aspx" class="nav-link">Login</a>
                <a href="#courses" class="nav-link">Courses</a>
                <a href="#contact" class="nav-link">Contact</a>
            </nav>

            <!-- Mobile Hamburger Icon -->
            <div class="hamburger-icon sm:hidden" id="mobile-menu-button">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </header>

    <!-- Mobile Navigation Overlay (Initially hidden) -->
    <div class="mobile-nav-overlay" id="mobile-nav-overlay">
        <nav class="flex flex-col space-y-8">
            <a href="Default.aspx" class="nav-link-mobile">Home</a>
            <a href="AboutUs.aspx" class="nav-link-mobile">About Us</a>
            <a href="NewStudentReg.aspx" class="nav-link-mobile">Student Registration</a>
            <a href="Login.aspx" class="nav-link-mobile">Login</a>
            <a href="#courses" class="nav-link-mobile">Courses</a>
            <a href="#contact" class="nav-link-mobile">Contact</a>
        </nav>
    </div>

    <!-- Hero Section -->
    <div class="wave"></div>
    <section class="text-center py-20 bg-white shadow-inner hero-bg-animated relative">
        <div class="absolute inset-0 bg-white opacity-90 z-0"></div> <!-- Semi-transparent overlay -->
        <div class="relative z-10 animate__animated animate__fadeInUp">
            <h2 class="text-6xl font-extrabold text-indigo-900 mb-8 leading-tight">Unlock Your Potential in Tech</h2>
            <p class="mt-6 text-2xl text-gray-700 max-w-4xl mx-auto leading-relaxed">At AIT, we provide world-class IT education, industry-recognized certifications, and practical training to launch your successful career in the digital age.</p>
            <img src="images/AIT Hero IMG.png" alt="AIT Hero" class="mx-auto w-4/5 md:w-3/5 lg:w-1/2 animate__animated animate__zoomIn mt-12 rounded-2xl shadow-2xl">
        </div>
    </section>

    <!-- About AIT Deep Dive Section -->
    <section class="py-20 bg-gray-50">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">About AIT: Our Vision</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-16 items-center">
                <div class="animate__animated animate__fadeInLeft animate__delay-0.5s">
                    <p class="text-lg text-gray-700 leading-relaxed mb-6">
                        AIT was founded with a clear vision: to bridge the gap between academic knowledge and industry demands. We believe in fostering a learning environment that is both rigorous and supportive, preparing our students not just for jobs, but for successful and fulfilling careers in the ever-evolving world of information technology.
                    </p>
                    <p class="text-lg text-gray-700 leading-relaxed">
                        Our commitment extends beyond the classroom, offering continuous support, mentorship, and opportunities for real-world project experience. We are more than an academy; we are a community dedicated to innovation and excellence.
                    </p>
                </div>
                <div class="animate__animated animate__fadeInRight animate__delay-0.5s">
                    <img src="images/AIT Modren Campus.png" alt="AIT Campus" class="rounded-2xl shadow-3xl w-full h-auto object-cover">
                </div>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-10 mt-16">
                <div class="info-card border-t-indigo-700 text-center animate__animated animate__fadeInUp animate__delay-1s">
                    <i class="fas fa-bullseye text-6xl text-indigo-700 mb-5"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Our Mission</h3>
                    <p class="text-gray-600">To provide world-class IT education that empowers individuals with practical skills and knowledge for global careers.</p>
                </div>
                <div class="info-card border-t-purple-700 text-center animate__animated animate__fadeInUp animate__delay-1.2s">
                    <i class="fas fa-lightbulb text-6xl text-purple-700 mb-5"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Our Vision</h3>
                    <p class="text-gray-600">To be a leading institution recognized for innovation, excellence, and significant contributions to the tech industry.</p>
                </div>
                <div class="info-card border-t-blue-700 text-center animate__animated animate__fadeInUp animate__delay-1.4s">
                    <i class="fas fa-hand-holding-heart text-6xl text-blue-700 mb-5"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Our Values</h3>
                    <p class="text-gray-600">Integrity, Innovation, Excellence, Collaboration, and Student Success are at our core.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose AIT Section -->
    <section class="py-20 bg-gray-100">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">Why Choose AIT?</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-10">
                <div class="info-card border-t-indigo-600 group animate__animated animate__fadeInUp animate__delay-0.5s">
                    <div class="text-center mb-5">
                        <i class="fas fa-user-tie text-6xl text-indigo-600 group-hover:scale-110 transition-transform duration-300"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Expert Faculty</h3>
                    <p class="text-gray-600">Learn from industry veterans and certified professionals with years of real-world experience.</p>
                </div>
                <div class="info-card border-t-green-600 group animate__animated animate__fadeInUp animate__delay-0.7s">
                    <div class="text-center mb-5">
                        <i class="fas fa-laptop-code text-6xl text-green-600 group-hover:rotate-3 transition-transform duration-300"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Hands-on Learning</h3>
                    <p class="text-gray-600">Practical, project-based curriculum ensures you gain applicable skills for the job market.</p>
                </div>
                <div class="info-card border-t-yellow-600 group animate__animated animate__fadeInUp animate__delay-0.9s">
                    <div class="text-center mb-5">
                        <i class="fas fa-handshake text-6xl text-yellow-600 group-hover:scale-110 transition-transform duration-300"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Career Support</h3>
                    <p class="text-gray-600">From resume building to interview prep, we guide you towards successful career placement.</p>
                </div>
                <div class="info-card border-t-purple-600 group animate__animated animate__fadeInUp animate__delay-1.1s">
                    <div class="text-center mb-5">
                        <i class="fas fa-book-open text-6xl text-purple-600 group-hover:rotate-6 transition-transform duration-300"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Modern Curriculum</h3>
                    <p class="text-gray-600">Our courses are constantly updated to reflect the latest industry trends and technologies.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Info Section (Trending Courses) -->
    <section id="courses" class="py-20 bg-white">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">🔥 Trending Courses</h2>
            <div class="grid md:grid-cols-3 gap-10 text-white">
                <div class="info-card bg-blue-700 text-white hover:shadow-2xl animate__animated animate__fadeInUp animate__delay-0.5s">
                    <h3 class="text-3xl font-semibold mb-4">Full Stack Web Development</h3>
                    <p class="mt-2 text-blue-100 text-lg">Learn HTML, CSS, JavaScript, React, ASP.NET, and SQL Server. Build modern web apps!</p>
                </div>
                <div class="info-card bg-green-600 text-white hover:shadow-2xl animate__animated animate__fadeInUp animate__delay-0.7s">
                    <h3 class="text-3xl font-semibold mb-4">Cloud Computing (AWS & Azure)</h3>
                    <p class="mt-2 text-green-100 text-lg">Get certified and master cloud deployment, serverless architecture, and DevOps fundamentals.</p>
                </div>
                <div class="info-card bg-yellow-600 text-white hover:shadow-2xl animate__animated animate__fadeInUp animate__delay-0.9s">
                    <h3 class="text-3xl font-semibold mb-4">Cybersecurity & Ethical Hacking</h3>
                    <p class="mt-2 text-yellow-100 text-lg">Protect networks and data. Learn security protocols, firewalls, ethical hacking, and forensics.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Popular Section -->
    <section class="py-20 bg-gray-100">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">💥 Most Popular Courses</h2>
            <div class="grid sm:grid-cols-2 md:grid-cols-4 gap-10 text-center">
                <div class="info-card border-t-purple-700 group animate__animated animate__fadeInUp animate__delay-0.5s">
                    <i class="fas fa-database text-6xl text-purple-700 mb-4 group-hover:scale-110 transition-transform duration-300"></i>
                    <h4 class="mt-4 text-2xl font-bold text-gray-900">SQL & Database Admin</h4>
                </div>
                <div class="info-card border-t-green-600 group animate__animated animate__fadeInUp animate__delay-0.7s">
                    <i class="fas fa-code text-6xl text-green-600 mb-4 group-hover:rotate-6 transition-transform duration-300"></i>
                    <h4 class="mt-4 text-2xl font-bold text-gray-900">Python Programming</h4>
                </div>
                <div class="info-card border-t-blue-600 group animate__animated animate__fadeInUp animate__delay-0.9s">
                    <i class="fas fa-cloud text-6xl text-blue-600 mb-4 group-hover:scale-110 transition-transform duration-300"></i>
                    <h4 class="mt-4 text-2xl font-bold text-gray-900">Cloud Architect</h4>
                </div>
                <div class="info-card border-t-red-600 group animate__animated animate__fadeInUp animate__delay-1.1s">
                    <i class="fas fa-shield-halved text-6xl text-red-600 mb-4 group-hover:rotate-3 transition-transform duration-300"></i>
                    <h4 class="mt-4 text-2xl font-bold text-gray-900">Cyber Security</h4>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Achievements Section -->
    <section class="py-20 bg-white">
        <div class="container mx-auto px-6 text-center">
            <h2 class="section-heading animate__animated animate__fadeInDown">🏆 Our Achievements</h2>
            <p class="text-xl text-gray-700 max-w-3xl mx-auto mb-12">
                Over the years, AIT has proudly contributed to the success of countless individuals and the growth of the IT industry.
            </p>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-10">
                <div class="info-card border-t-orange-500 animate__animated animate__fadeInUp animate__delay-0.5s">
                    <i class="fas fa-users text-6xl text-orange-500 mb-4"></i>
                    <h3 class="text-5xl font-extrabold text-gray-900">5000+</h3>
                    <p class="text-xl text-gray-600">Successful Graduates</p>
                </div>
                <div class="info-card border-t-teal-500 animate__animated animate__fadeInUp animate__delay-0.7s">
                    <i class="fas fa-briefcase text-6xl text-teal-500 mb-4"></i>
                    <h3 class="text-5xl font-extrabold text-gray-900">95%</h3>
                    <p class="text-xl text-gray-600">Placement Rate</p>
                </div>
                <div class="info-card border-t-pink-500 animate__animated animate__fadeInUp animate__delay-0.9s">
                    <i class="fas fa-award text-6xl text-pink-500 mb-4"></i>
                    <h3 class="text-5xl font-extrabold text-gray-900">10+</h3>
                    <p class="text-xl text-gray-600">Industry Awards</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Student Testimonials Section -->
    <section class="py-20 bg-gray-100">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">🌟 What Our Students Say</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-10">
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-0.5s">
                    <img src="https://placehold.co/90x90/e0e7ff/4338ca?text=SS" alt="Syed Saqueeb" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-indigo-200">
                    <p class="testimonial-quote text-lg">"AIT transformed my career! The Full Stack Web Development course was incredibly thorough, and the instructors were always there to help. Highly recommend!"</p>
                    <p class="testimonial-author text-lg">- Syed Saqueeb, Web Developer</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-0.7s">
                    <img src="https://placehold.co/90x90/d1fae5/065f46?text=KA" alt="Khan Arbaz" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-green-200">
                    <p class="testimonial-quote text-lg">"The Cloud Computing program at AIT gave me the skills and confidence to land my dream job. The hands-on labs were a game-changer."</p>
                    <p class="testimonial-author text-lg">- Khan Arbaz, Cloud Engineer</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-0.9s">
                    <img src="https://placehold.co/90x90/fffbeb/b45309?text=FB" alt="Fatima Begum" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-yellow-200">
                    <p class="testimonial-quote text-lg">"I never thought I could get into cybersecurity, but AIT made it accessible and exciting. The practical approach is what sets them apart."</p>
                    <p class="testimonial-author text-lg">- Fatima Begum, Security Analyst</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-1.1s">
                    <img src="https://placehold.co/90x90/ffe4e6/be185d?text=AK" alt="Ahmed Khan" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-red-200">
                    <p class="testimonial-quote text-lg">"The Python course was fantastic! Clear explanations and challenging projects really solidified my understanding. AIT is top-notch."</p>
                    <p class="testimonial-author text-lg">- Ahmed Khan, Data Scientist</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-1.3s">
                    <img src="https://placehold.co/90x90/e0f2fe/0369a1?text=AS" alt="Aisha Siddiqui" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-blue-200">
                    <p class="testimonial-quote text-lg">"From zero to hero in SQL! The database administration course was comprehensive and directly applicable to my new role."</p>
                    <p class="testimonial-author text-lg">- Aisha Siddiqui, Database Administrator</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-1.5s">
                    <img src="https://placehold.co/90x90/dcfce7/16a34a?text=IM" alt="Imran Malik" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-green-200">
                    <p class="testimonial-quote text-lg">"The career support at AIT is unparalleled. They helped me refine my resume and prepare for interviews, leading to a great job offer."</p>
                    <p class="testimonial-author text-lg">- Imran Malik, IT Consultant</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Career Opportunities Section -->
    <section class="py-20 bg-white">
        <div class="container mx-auto px-6 text-center">
            <h2 class="section-heading animate__animated animate__fadeInDown">🚀 Your Future Starts Here</h2>
            <p class="text-xl text-gray-700 max-w-3xl mx-auto mb-12">AIT graduates are highly sought after in the industry. Explore the diverse career paths our programs prepare you for:</p>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-10">
                <div class="info-card border-t-blue-700 group animate__animated animate__fadeInUp animate__delay-0.5s">
                    <i class="fas fa-laptop-code text-6xl text-blue-700 mb-4 group-hover:scale-110 transition-transform duration-300"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Software Developer</h3>
                    <p class="text-gray-600">Build innovative applications and systems.</p>
                </div>
                <div class="info-card border-t-teal-600 group animate__animated animate__fadeInUp animate__delay-0.7s">
                    <i class="fas fa-cloud-upload-alt text-6xl text-teal-600 mb-4 group-hover:rotate-3 transition-transform duration-300"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">DevOps Engineer</h3>
                    <p class="text-gray-600">Streamline software development and operations.</p>
                </div>
                <div class="info-card border-t-orange-600 group animate__animated animate__fadeInUp animate__delay-0.9s">
                    <i class="fas fa-chart-line text-6xl text-orange-600 mb-4 group-hover:scale-110 transition-transform duration-300"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Data Analyst</h3>
                    <p class="text-gray-600">Extract insights from data to drive business decisions.</p>
                </div>
                <div class="info-card border-t-pink-600 group animate__animated animate__fadeInUp animate__delay-1.1s">
                    <i class="fas fa-user-shield text-6xl text-pink-600 mb-4 group-hover:rotate-6 transition-transform duration-300"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Cybersecurity Specialist</h3>
                    <p class="text-gray-600">Protect digital assets from threats.</p>
                </div>
                <div class="info-card border-t-indigo-600 group animate__animated animate__fadeInUp animate__delay-1.3s">
                    <i class="fas fa-project-diagram text-6xl text-indigo-600 mb-4 group-hover:scale-110 transition-transform duration-300"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">IT Project Manager</h3>
                    <p class="text-gray-600">Lead and manage technology projects.</p>
                </div>
                <div class="info-card border-t-lime-600 group animate__animated animate__fadeInUp animate__delay-1.5s">
                    <i class="fas fa-network-wired text-6xl text-lime-600 mb-4 group-hover:rotate-3 transition-transform duration-300"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Network Administrator</h3>
                    <p class="text-gray-600">Design, implement, and maintain computer networks.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- AIT Exam Portal Section -->
    <section class="py-20 bg-gray-50 text-center">
        <div class="container mx-auto px-6 exam-portal-section animate__animated animate__fadeInUp">
            <div class="relative z-10">
                <h2 class="text-6xl font-extrabold text-white mb-8 animate__animated animate__fadeInDown">
                    <i class="fas fa-laptop-code mr-6 text-teal-300 animate__animated animate__heartBeat animate__infinite"></i> AIT Exam Portal
                </h2>
                <p class="text-2xl text-gray-200 max-w-4xl mx-auto mb-12 leading-relaxed">
                    Experience seamless and interactive online examinations. Track your progress, attempt mock tests, and prepare for success with our intuitive and secure exam portal. Your journey to certification starts here!
                </p>
                <a href="Login.aspx" class="exam-portal-button animate__animated animate__pulse animate__infinite animate__delay-1s">
                    Access Exam Portal <i class="fas fa-arrow-right ml-3"></i>
                </a>
            </div>
        </div>
    </section>

    <!-- Call to Action Section -->
    <section class="py-20 bg-gradient-to-r from-indigo-700 to-purple-800 text-white text-center">
        <div class="container mx-auto px-6">
            <h2 class="text-5xl font-extrabold mb-8 animate__animated animate__fadeInUp">Ready to Start Your Journey?</h2>
            <p class="text-xl max-w-3xl mx-auto mb-12 animate__animated animate__fadeInUp animate__delay-0.5s">
                Join AIT today and take the first step towards a rewarding career in technology. Our expert-led courses and dedicated career support will guide you every step of the way. Don't miss out on the opportunity to transform your future!
            </p>
            <a href="NewStudentReg.aspx" class="enroll-now-button animate__animated animate__bounceIn animate__delay-1s">
                Enroll Now! <i class="fas fa-arrow-alt-circle-right ml-4"></i>
            </a>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="py-20 bg-gray-50">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">📞 Get in Touch</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-16 items-center">
                <div class="animate__animated animate__fadeInLeft animate__delay-0.5s">
                    <p class="text-lg text-gray-700 leading-relaxed mb-6">
                        Have questions about our courses, admissions, or anything else? Feel free to reach out to us. Our team is here to assist you!
                    </p>
                    <div class="space-y-6 text-xl text-gray-700">
                        <p><i class="fas fa-map-marker-alt text-indigo-600 mr-3"></i> 123 Tech Avenue, Innovation City, IT 90210</p>
                        <p><i class="fas fa-phone-alt text-indigo-600 mr-3"></i> +1 (555) 123-4567</p>
                        <p><i class="fas fa-envelope text-indigo-600 mr-3"></i> info@aitexamportal.com</p>
                        <div class="flex space-x-6 mt-6">
                            <a href="#" class="text-indigo-600 hover:text-indigo-800 transition-colors duration-300 text-3xl"><i class="fab fa-facebook-square"></i></a>
                            <a href="#" class="text-indigo-600 hover:text-indigo-800 transition-colors duration-300 text-3xl"><i class="fab fa-twitter-square"></i></a>
                            <a href="#" class="text-indigo-600 hover:text-indigo-800 transition-colors duration-300 text-3xl"><i class="fab fa-linkedin"></i></a>
                            <a href="#" class="text-indigo-600 hover:text-indigo-800 transition-colors duration-300 text-3xl"><i class="fab fa-instagram-square"></i></a>
                        </div>
                    </div>
                </div>
                <div class="animate__animated animate__fadeInRight animate__delay-0.5s">
                    <form class="bg-white p-8 rounded-2xl shadow-xl space-y-6">
                        <h3 class="text-3xl font-bold text-gray-900 mb-6 text-center">Send Us a Message</h3>
                        <div>
                            <label for="name" class="block text-gray-700 text-lg font-semibold mb-2">Name</label>
                            <input type="text" id="name" name="name" class="w-full p-4 border border-gray-300 rounded-lg focus:ring-indigo-500 focus:border-indigo-500 text-lg" placeholder="Your Name">
                        </div>
                        <div>
                            <label for="email" class="block text-gray-700 text-lg font-semibold mb-2">Email</label>
                            <input type="email" id="email" name="email" class="w-full p-4 border border-gray-300 rounded-lg focus:ring-indigo-500 focus:border-indigo-500 text-lg" placeholder="your@example.com">
                        </div>
                        <div>
                            <label for="message" class="block text-gray-700 text-lg font-semibold mb-2">Message</label>
                            <textarea id="message" name="message" rows="5" class="w-full p-4 border border-gray-300 rounded-lg focus:ring-indigo-500 focus:border-indigo-500 text-lg" placeholder="Your message..."></textarea>
                        </div>
                        <button type="submit" class="w-full bg-indigo-600 hover:bg-indigo-700 text-white font-bold py-4 px-6 rounded-lg transition-colors duration-300 text-xl shadow-lg">Send Message</button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-gray-900 text-white py-10">
        <div class="container mx-auto px-6 text-center">
            <div class="flex flex-col md:flex-row justify-between items-center mb-8">
                <div class="mb-6 md:mb-0">
                    <h3 class="text-3xl font-bold mb-3">AIT Exam Portal</h3>
                    <p class="text-gray-400">&copy; <%= DateTime.Now.Year %> All rights reserved.</p>
                </div>
                <div class="flex space-x-6">
                    <a href="#" class="text-gray-400 hover:text-white transition-colors duration-300 text-2xl"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors duration-300 text-2xl"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors duration-300 text-2xl"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors duration-300 text-2xl"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            <div class="border-t border-gray-700 pt-8 text-gray-500 text-sm">
                <p>Designed with <i class="fas fa-heart text-red-500 mx-1"></i> by AIT Team</p>
            </div>
        </div>
    </footer>

    <script>
        // JavaScript for mobile menu toggle
        document.addEventListener('DOMContentLoaded', () => {
            const mobileMenuButton = document.getElementById('mobile-menu-button');
        const mobileNavOverlay = document.getElementById('mobile-nav-overlay');

        mobileMenuButton.addEventListener('click', () => {
            mobileMenuButton.classList.toggle('open');
        mobileNavOverlay.classList.toggle('open');
        });

        // Close mobile menu when a link is clicked
        mobileNavOverlay.querySelectorAll('a').forEach(link => {
            link.addEventListener('click', () => {
                mobileMenuButton.classList.remove('open');
        mobileNavOverlay.classList.remove('open');
        });
        });
        });
    </script>
</body>
</html>
