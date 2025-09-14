<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>St. Rose of Lima Catholic School, Inc.</title>

    <link href="assets/image/logo3.png" rel="icon">
    <link href="assets/css/style-home.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/font.css">
    <link rel="stylesheet" href="assets/font-awesome/all.min.css">
</head>

<body>
    <!-- STARTS OF NAVIGATION HEADER SECTION -->
    <header>
        <div class="logo">
            <img src="assets/image/logo3.png" alt="strose logo">
        </div>

        <h1 class="logo-name">St. Rose of Lima Catholic School, Inc.</h1>

        <nav class="navbar">
            <a href="#">Home</a>
            <a href="#announcement">Announcements</a>
            <a href="#about">About</a>
            <a href="login.php">Login</a>
        </nav>

        <!-- <div class="icons">

            <div id="menu-bar" class="fas fa-bars"></div>
        </div> -->

    </header>
    <!-- ENDS OF NAVIGATION HEADER SECTION -->



    <!-- STARTS OF HOME HERO SECTION -->
    <section class="home" id="home"
        style="background: url(assets/image/strose.jfif); background-repeat: no-repeat; background-position: center; background-size: cover;">


        <div style="text-align: center; color: #fff;">
            <h1 style="font-size: 5rem; font-weight: bold; text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.5);">
                Students <span style="color: Maroon;">Academic</span> Portal
            </h1>
        </div>



    </section>
    <!-- ENDS OF HOME HERO SECTION -->
    <!-- STARTS OF HOME HERO SECTION -->


    </section>
    <!-- ENDS OF HOME HERO SECTION -->

    <!-- ANNOUNCEMENT SECTION -->
    <section class="announcement" id="announcement">
        <div class="container">
            <h1 class="section-title">Announcements</h1>
            <?php include 'include/announcement.php'; ?>
        </div>
    </section>
    <!-- END OF ANNOUNCEMENT SECTION -->



    <!-- STARTS OF ABOUT TCU SECTION -->
    <section class="about" id="about">

        <h1 class="about-heading">
            <span>A</span>
            <span>B</span>
            <span>O</span>
            <span>U</span>
            <span>T</span>
            <span class="space"></span>
            <span>S</span>
            <span>R</span>
            <span>L</span>
            <span>C</span>
            <span>S</span>
        </h1>

        <div class="box-container">

            <div class="box">
                <hr style="border: .3rem solid #666;">
                <div class="content">
                    <img src="assets/image/philosophy.png" class="img-2">
                    <h3>PHILOSOPY</h3>
                    <p>"Catholic education is excellence-driven, learner-centered, transformative, holistic and oriented
                        towards service in the examples of Jesus Christ."</p>

                </div>
            </div>

            <div class="box">
                <hr style="border: .3rem solid #666;">
                <div class="content">
                    <img src="assets/image/vision.png" class="img-1">
                    <h3>VISION</h3>
                    <p>"St. Rosa of Lima Catholic School is an educational community inspired by the spirituality of St.
                        Rose of Lima, centered in the person, life and mission of Jesus Christ, committed to a
                        transformative and holistic Catholic Education towards the fullness of life."</p>
                </div>

            </div>

            <div class="box">
                <hr style="border: .3rem solid #666;">
                <div class="content">
                    <img src="assets/image/mission.png" class="img-2">
                    <h3>MISSION</h3>
                    <p>"<b>Commitment 1.<br></b> Boldy promote the living out of Catholic Faith and identity.<br>
                        <b>Commitment 2.<br></b> Sustainably nurture a school community in the spirit of servant
                        leadership."
                    </p>

                </div>
            </div>

        </div>

    </section>

    <!-- ENDS OF ABOUT TAGUIG SECTION -->



    <!-- STARTS OF FOOTER SECTION -->
    <footer id="try">
        <div class="container">
            <div class="box">
                <h3>St. Rose of Lima Catholic School, Inc.</h3>
                <p>Brgy. Rizal, Sta. Rosa, Nueva Ecija</p>
                <a href="https://www.facebook.com/srlcsofficial"><img src="assets/image/logo3.png"
                        alt="strose logo"></a>
                <!-- <a href="https://taguig.gov.ph/"><img src="assets/image/TAGUIG.png" alt="TAGUIG logo"></a> -->
                <a href="https://www.deped.gov.ph/"><img src="assets/image/deped.png" alt="deped logo"></a>
                <hr class="footer-hr">

            </div>
        </div>
    </footer>
    <!-- ENDS OF FOOTER SECTION -->


    <!-- js link -->
    <script src="js/main.js"></script>
</body>

</html>