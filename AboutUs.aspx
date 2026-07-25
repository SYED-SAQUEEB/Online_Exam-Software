<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AboutUs.aspx.cs" Inherits="AboutUs" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>AIT Exam Portal - About Us</title>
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

        /* Hero Section Wave (reused from Default.aspx) */
        .wave {
            position: relative;
            height: 180px; /* Slightly taller wave */
            background: linear-gradient(135deg, #4f46e5, #6d28d9);
            border-bottom-left-radius: 60% 30%; /* More pronounced curve */
            border-bottom-right-radius: 60% 30%;
            box-shadow: inset 0 -15px 30px rgba(0,0,0,0.15); /* Deeper inner shadow */
        }

        /* Section Heading Animation (reused from Default.aspx) */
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

        /* Card Base Styles (reused from Default.aspx) */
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

        /* Icon animations within cards (reused from Default.aspx) */
        .info-card .fas {
            transition: transform 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
        }
        .info-card:hover .fas {
            transform: scale(1.2) rotate(5deg);
        }

        /* Testimonial Card (reused from Default.aspx) */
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

        /* Exam Portal Section (reused from Default.aspx) */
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

        /* Gallery Image Hover (reused from Default.aspx) */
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

        /* Header navigation hover (reused from Default.aspx) */
        header nav a {
            position: relative;
            overflow: hidden;
            padding: 0.5rem 0.75rem; /* Added padding for better hover area */
            border-radius: 0.5rem; /* Slightly rounded background */
            transition: background-color 0.3s ease;
        }
        header nav a::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background-color: #facc15; /* yellow-400 */
            transform: translateX(-100%);
            transition: transform 0.3s ease-out;
        }
        header nav a:hover::after {
            transform: translateX(0%);
        }
        header nav a:hover {
            background-color: rgba(255, 255, 255, 0.1); /* Subtle background on hover */
        }

        /* Enhanced Enroll Now Button (reused from Default.aspx) */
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

        /* Specific styles for About Us page */
        .about-hero-text {
            color: #312e81; /* indigo-900 */
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
        }

        .timeline-item {
            position: relative;
            padding-left: 2.5rem;
            margin-bottom: 2rem;
            border-left: 4px solid #6366f1; /* indigo-500 */
        }
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -0.75rem; /* Adjust to align with border */
            top: 0.5rem;
            width: 1.5rem;
            height: 1.5rem;
            background-color: #6366f1; /* indigo-500 */
            border-radius: 50%;
            border: 4px solid #f8fafc; /* body background color */
            box-shadow: 0 0 0 3px #6366f1;
            z-index: 10;
        }
        .timeline-year {
            font-size: 1.5rem;
            font-weight: 700;
            color: #4f46e5; /* indigo-600 */
            margin-bottom: 0.5rem;
        }
        .timeline-content {
            background-color: #ffffff;
            padding: 1.5rem;
            border-radius: 0.75rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s ease;
        }
        .timeline-content:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.12);
        }

        .tech-icon-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
            gap: 1.5rem;
            padding: 2rem;
            background-color: #ffffff;
            border-radius: 1.5rem;
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        .tech-icon-item {
            text-align: center;
            padding: 1rem;
            border-radius: 0.75rem;
            transition: all 0.3s ease;
        }
        .tech-icon-item:hover {
            background-color: #eff6ff; /* blue-50 */
            transform: scale(1.05);
        }
        .tech-icon {
            font-size: 3.5rem;
            margin-bottom: 0.5rem;
            color: #4f46e5; /* indigo-600 */
        }
        .tech-name {
            font-weight: 600;
            color: #1f2937;
        }
    </style>
</head>
<body class="bg-gray-50 text-gray-800">
    <!-- Header -->
    <header class="bg-gradient-to-r from-indigo-700 to-purple-800 p-5 text-white shadow-xl sticky top-0 z-50">
        <div class="container mx-auto flex flex-col sm:flex-row justify-between items-center">
            <h1 class="text-4xl font-extrabold animate__animated animate__fadeInLeft mb-3 sm:mb-0">AIT Exam Portal</h1>
            <nav class="space-x-2 sm:space-x-4 text-xl animate__animated animate__fadeInRight">
                <a href="Default.aspx" class="hover:text-yellow-300 transition duration-300">Home</a>
                <a href="AboutUs.aspx" class="hover:text-yellow-300 transition duration-300 bg-white bg-opacity-10 rounded-md">About Us</a> <!-- Active link style -->
                <a href="NewStudentReg.aspx" class="hover:text-yellow-300 transition duration-300">Student Registration</a>
                <a href="Login.aspx" class="hover:text-yellow-300 transition duration-300">Login</a>
                <a href="#courses" class="hover:text-yellow-300 transition duration-300">Courses</a>
                <a href="#contact" class="hover:text-yellow-300 transition duration-300">Contact</a>
            </nav>
        </div>
    </header>

    <!-- Hero Section for About Us -->
    <div class="wave"></div>
    <section class="text-center py-20 bg-white shadow-inner relative">
        <div class="absolute inset-0 bg-white opacity-90 z-0"></div>
        <div class="relative z-10 animate__animated animate__fadeInUp">
            <h2 class="text-6xl font-extrabold about-hero-text mb-8 leading-tight">About AIT: Our Journey to Excellence</h2>
            <p class="mt-6 text-2xl text-gray-700 max-w-4xl mx-auto leading-relaxed">
                Discover the story behind the Academy of Information Technologies, our commitment to innovation, and our passion for shaping future tech leaders.
            </p>
        </div>
    </section>

    <!-- Our Story Section -->
    <section class="py-20 bg-gray-50">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">Our Story & Milestones</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-16 items-center">
                <div class="animate__animated animate__fadeInLeft animate__delay-0.5s">
                    <p class="text-lg text-gray-700 leading-relaxed mb-6">
                        Founded in 20XX, AIT began with a simple yet powerful idea: to make cutting-edge IT education accessible to everyone. From humble beginnings as a small training center, we have grown into a renowned institution, driven by the success of our students and the evolving demands of the global tech landscape.
                    </p>
                    <p class="text-lg text-gray-700 leading-relaxed mb-6">
                        Our journey has been marked by continuous innovation in curriculum design, adoption of the latest technologies, and a relentless focus on practical, hands-on learning. We've celebrated thousands of successful placements, numerous industry recognitions, and the establishment of strong ties with leading tech companies.
                    </p>
                    <p class="text-lg text-gray-700 leading-relaxed">
                        Every milestone is a testament to our dedicated faculty, our visionary leadership, and most importantly, the hard work and determination of our students who carry the AIT legacy into the world.
                    </p>
                </div>
                <div class="animate__animated animate__fadeInRight animate__delay-0.5s">
                    <img src="images/AIT HOstory.png" alt="AIT History" class="rounded-2xl shadow-3xl w-full h-auto object-cover">
                </div>
            </div>

            <!-- Timeline of Milestones -->
            <div class="mt-20 max-w-4xl mx-auto">
                <h3 class="text-3xl font-bold text-center text-indigo-700 mb-10">Key Milestones</h3>
                <div class="timeline-item animate__animated animate__fadeInUp animate__delay-1s">
                    <div class="timeline-year">20XX</div>
                    <div class="timeline-content">
                        <h4 class="text-xl font-semibold text-gray-900 mb-2">AIT Founded</h4>
                        <p class="text-gray-600">Established as a small IT training center with a focus on foundational programming.</p>
                    </div>
                </div>
                <div class="timeline-item animate__animated animate__fadeInUp animate__delay-1.2s">
                    <div class="timeline-year">20XX+2</div>
                    <div class="timeline-content">
                        <h4 class="text-xl font-semibold text-gray-900 mb-2">First Certification Program Launched</h4>
                        <p class="text-gray-600">Introduced industry-recognized certification courses in Networking and Database Management.</p>
                    </div>
                </div>
                <div class="timeline-item animate__animated animate__fadeInUp animate__delay-1.4s">
                    <div class="timeline-year">20XX+5</div>
                    <div class="timeline-content">
                        <h4 class="text-xl font-semibold text-gray-900 mb-2">Expansion & New Campus</h4>
                        <p class="text-gray-600">Opened a larger, state-of-the-art campus with advanced labs and increased student capacity.</p>
                    </div>
                </div>
                <div class="timeline-item animate__animated animate__fadeInUp animate__delay-1.6s">
                    <div class="timeline-year">20XX+8</div>
                    <div class="timeline-content">
                        <h4 class="text-xl font-semibold text-gray-900 mb-2">Online Learning Platform Introduced</h4>
                        <p class="text-gray-600">Launched a comprehensive online learning portal, expanding reach globally.</p>
                    </div>
                </div>
                <div class="timeline-item animate__animated animate__fadeInUp animate__delay-1.8s">
                    <div class="timeline-year">20XX+10</div>
                    <div class="timeline-content">
                        <h4 class="text-xl font-semibold text-gray-900 mb-2">Achieved 95% Placement Rate</h4>
                        <p class="text-gray-600">A significant milestone reflecting our commitment to student career success.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Philosophy Section -->
    <section class="py-20 bg-white">
        <div class="container mx-auto px-6 text-center">
            <h2 class="section-heading animate__animated animate__fadeInDown">Our Philosophy: Learn, Innovate, Lead</h2>
            <p class="text-xl text-gray-700 max-w-3xl mx-auto mb-12">
                At AIT, our educational philosophy is built on three core pillars: comprehensive learning, fostering innovation, and developing leadership qualities in every student.
            </p>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-10">
                <div class="info-card border-t-indigo-600 animate__animated animate__fadeInUp animate__delay-0.5s">
                    <i class="fas fa-graduation-cap text-6xl text-indigo-600 mb-4"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Comprehensive Learning</h3>
                    <p class="text-gray-600">Our curriculum covers theoretical foundations and practical applications, ensuring deep understanding.</p>
                </div>
                <div class="info-card border-t-green-600 animate__animated animate__fadeInUp animate__delay-0.7s">
                    <i class="fas fa-lightbulb text-6xl text-green-600 mb-4"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Fostering Innovation</h3>
                    <p class="text-gray-600">We encourage creative problem-solving and provide platforms for students to develop new ideas.</p>
                </div>
                <div class="info-card border-t-yellow-600 animate__animated animate__fadeInUp animate__delay-0.9s">
                    <i class="fas fa-users-line text-6xl text-yellow-600 mb-4"></i>
                    <h3 class="text-2xl font-bold text-gray-900 mb-3">Developing Leaders</h3>
                    <p class="text-gray-600">Beyond technical skills, we nurture communication, teamwork, and ethical leadership.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Technology & Infrastructure Section -->
    <section class="py-20 bg-gray-100">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">Cutting-Edge Technology & Infrastructure</h2>
            <p class="text-xl text-gray-700 max-w-3xl mx-auto mb-12 text-center">
                AIT is equipped with state-of-the-art facilities and the latest software and hardware to provide an immersive learning experience.
            </p>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-16 items-center">
                <div class="animate__animated animate__fadeInLeft animate__delay-0.5s">
                    <img src="https://placehold.co/700x450/d1fae5/065f46?text=AIT+Labs" alt="AIT Labs" class="rounded-2xl shadow-3xl w-full h-auto object-cover">
                </div>
                <div class="animate__animated animate__fadeInRight animate__delay-0.5s">
                    <h3 class="text-3xl font-bold text-gray-900 mb-6">Our Advanced Learning Environment</h3>
                    <ul class="list-disc list-inside text-lg text-gray-700 space-y-4">
                        <li><i class="fas fa-check-circle text-green-500 mr-2"></i> High-performance computing labs with dedicated workstations.</li>
                        <li><i class="fas fa-check-circle text-green-500 mr-2"></i> Cloud-based virtual labs for remote access to specialized software.</li>
                        <li><i class="fas fa-check-circle text-green-500 mr-2"></i> Dedicated cybersecurity forensics and ethical hacking environments.</li>
                        <li><i class="fas fa-check-circle text-green-500 mr-2"></i> Industry-standard software licenses (e.g., Visual Studio, SQL Server, Adobe Creative Suite).</li>
                        <li><i class="fas fa-check-circle text-green-500 mr-2"></i> Robust network infrastructure with high-speed internet.</li>
                        <li><i class="fas fa-check-circle text-green-500 mr-2"></i> Collaborative workspaces equipped with modern presentation tools.</li>
                    </ul>
                </div>
            </div>

            <div class="mt-20">
                <h3 class="text-3xl font-bold text-center text-indigo-700 mb-10">Technologies We Master</h3>
                <div class="tech-icon-grid animate__animated animate__fadeInUp animate__delay-1s">
                    <div class="tech-icon-item">
                        <i class="fab fa-react tech-icon"></i>
                        <p class="tech-name">React.js</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fab fa-angular tech-icon"></i>
                        <p class="tech-name">Angular</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fab fa-vuejs tech-icon"></i>
                        <p class="tech-name">Vue.js</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fab fa-python tech-icon"></i>
                        <p class="tech-name">Python</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fab fa-java tech-icon"></i>
                        <p class="tech-name">Java</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fas fa-cogs tech-icon"></i>
                        <p class="tech-name">ASP.NET</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fas fa-database tech-icon"></i>
                        <p class="tech-name">SQL Server</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fab fa-aws tech-icon"></i>
                        <p class="tech-name">AWS Cloud</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fab fa-microsoft tech-icon"></i>
                        <p class="tech-name">Azure Cloud</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fas fa-shield-alt tech-icon"></i>
                        <p class="tech-name">Cybersecurity</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fas fa-chart-bar tech-icon"></i>
                        <p class="tech-name">Data Analytics</p>
                    </div>
                    <div class="tech-icon-item">
                        <i class="fas fa-mobile-alt tech-icon"></i>
                        <p class="tech-name">Mobile Dev</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Faculty Section (using testimonial card style for consistency) -->
    <section class="py-20 bg-white">
        <div class="container mx-auto px-6">
            <h2 class="section-heading animate__animated animate__fadeInDown">Meet Our Expert Faculty</h2>
            <p class="text-xl text-gray-700 max-w-3xl mx-auto mb-12 text-center">
                Our instructors are industry leaders and passionate educators dedicated to your success.
            </p>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-10">
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-0.5s">
                    <img src="https://placehold.co/90x90/a78bfa/ffffff?text=Prof.A" alt="Professor A" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-purple-200">
                    <h3 class="text-xl font-bold text-gray-900 mb-2">Prof. Alisha Rahman</h3>
                    <p class="text-gray-600 mb-4">Lead Instructor, Web Development</p>
                    <p class="testimonial-quote text-md">"Passionate about creating intuitive web experiences. I love guiding students from basic concepts to building complex applications."</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-0.7s">
                    <img src="https://placehold.co/90x90/60a5fa/ffffff?text=Dr.B" alt="Dr. B" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-blue-200">
                    <h3 class="text-xl font-bold text-gray-900 mb-2">Dr. Bilal Khan</h3>
                    <p class="text-gray-600 mb-4">Head of Cloud & DevOps</p>
                    <p class="testimonial-quote text-md">"My focus is on demystifying cloud technologies and making students proficient in deploying scalable, secure solutions."</p>
                </div>
                <div class="testimonial-card animate__animated animate__fadeInUp animate__delay-0.9s">
                    <img src="https://placehold.co/90x90/fbbf24/ffffff?text=Ms.C" alt="Ms. C" class="rounded-full w-24 h-24 object-cover mb-5 shadow-lg border-4 border-yellow-200">
                    <h3 class="text-xl font-bold text-gray-900 mb-2">Ms. Zara Fatima</h3>
                    <p class="text-gray-600 mb-4">Cybersecurity Specialist</p>
                    <p class="testimonial-quote text-md">"Empowering the next generation of cybersecurity defenders to protect digital frontiers. Security is everyone's responsibility!"</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action Section (reused from Default.aspx) -->
    <section class="py-20 bg-gradient-to-r from-indigo-700 to-purple-800 text-white text-center">
        <div class="container mx-auto px-6">
            <h2 class="text-5xl font-extrabold mb-8 animate__animated animate__fadeInUp">Ready to Start Your Journey?</h2>
            <p class="text-xl max-w-3xl mx-auto mb-12">Enroll today and take the first step towards a rewarding career in information technology. Our team is ready to assist you!</p>
            <a href="NewStudentReg.aspx" class="enroll-now-button animate__animated animate__pulse animate__infinite animate__delay-1s">Enroll Now!</a>
        </div>
    </section>

    <!-- Footer (reused from Default.aspx) -->
    <footer id="contact" class="bg-gradient-to-r from-purple-800 to-indigo-800 text-white text-center p-12 mt-16">
        <div class="container mx-auto grid grid-cols-1 md:grid-cols-3 gap-10">
            <div class="animate__animated animate__fadeInLeft">
                <h3 class="text-3xl font-bold mb-5">AIT - Academy of Information Technologies</h3>
                <p class="text-purple-100 mb-3 text-lg">Your partner in IT education and career growth.</p>
                <p class="text-purple-100 text-lg">© 2025 All rights reserved.</p>
            </div>
            <div class="animate__animated animate__fadeInUp">
                <h3 class="text-2xl font-bold mb-5">Quick Links</h3>
                <ul class="space-y-3 text-lg">
                    <li><a href="Default.aspx" class="hover:text-yellow-300 transition duration-300">Home</a></li>
                    <li><a href="AboutUs.aspx" class="hover:text-yellow-300 transition duration-300">About Us</a></li>
                    <li><a href="NewStudentReg.aspx" class="hover:text-yellow-300 transition duration-300">Student Registration</a></li>
                    <li><a href="Login.aspx" class="hover:text-yellow-300 transition duration-300">Login</a></li>
                    <li><a href="#courses" class="hover:text-yellow-300 transition duration-300">Courses</a></li>
                </ul>
            </div>
            <div class="animate__animated animate__fadeInRight">
                <h3 class="text-2xl font-bold mb-5">Contact Us</h3>
                <p class="flex items-center justify-center mb-3 text-lg"><i class="fas fa-map-marker-alt mr-3 text-yellow-300"></i> 123 IT Avenue, Tech City, 12345</p>
                <p class="flex items-center justify-center mb-3 text-lg"><i class="fas fa-phone mr-3 text-yellow-300"></i> +1 (555) 123-4567</p>
                <p class="flex items-center justify-center mb-3 text-lg"><i class="fas fa-envelope mr-3 text-yellow-300"></i> info@ait.edu</p>
                <div class="mt-6 text-3xl space-x-5">
                    <a href="#" class="hover:text-yellow-300 transition duration-300"><i class="fab fa-facebook"></i></a>
                    <a href="#" class="hover:text-yellow-300 transition duration-300"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="hover:text-yellow-300 transition duration-300"><i class="fab fa-linkedin"></i></a>
                    <a href="#" class="hover:text-yellow-300 transition duration-300"><i class="fab fa-twitter"></i></a>
                </div>
            </div>
        </div>
    </footer>
</body>
</html>
