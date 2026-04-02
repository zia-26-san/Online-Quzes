<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>C Programming Quiz</title>
    <style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    line-height: 1.6;
    margin: 0;
    padding: 20px;
    background-color: #f4f4f9;
    color: #333;
}

.container {
    width: 100%;
    max-width: 800px;
    margin: 0 auto;
    padding: 20px;
    background-color: #fff;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    border-radius: 8px;
    /* Remove any max-height or overflow constraints */
    overflow: visible;
}

header {
    text-align: center;
    padding-bottom: 20px;
    border-bottom: 1px solid #eee;
    margin-bottom: 20px;
}

h1 {
    color: #2c3e50;
    margin-bottom: 10px;
}

.quiz-form {
    margin-bottom: 30px;
    /* Ensure no overflow constraints */
    overflow: visible;
    /* Force all children to be visible */
    display: block;
}

.question {
    background-color: #f8f9fa;
    padding: 15px;
    margin-bottom: 20px;
    border-left: 4px solid #6c5ce7;
    border-radius: 4px;
    /* Make sure each question is fully visible */
    display: block;
    visibility: visible;
    opacity: 1;
    position: static;
    /* Ensure enough space */
    min-height: 100px;
}

/* Make sure no questions are hidden by accident */
.question:nth-child(n+14) {
    display: block !important;
    visibility: visible !important;
    opacity: 1 !important;
}

.question h3 {
    margin-top: 0;
    color: #2c3e50;
    font-size: 1.2rem;
}

.options {
    margin-left: 20px;
}

.option {
    margin: 8px 0;
    /* Make sure options are visible */
    display: block;
}

input[type="radio"] {
    margin-right: 10px;
}

.button-container {
    text-align: center;
    margin-top: 30px;
    margin-bottom: 30px;
    /* Ensure the button is visible */
    display: block;
}

.submit-btn {
    background-color: #6c5ce7;
    color: white;
    border: none;
    padding: 10px 20px;
    font-size: 16px;
    cursor: pointer;
    border-radius: 4px;
    transition: background-color 0.3s;
}

.submit-btn:hover {
    background-color: #5649c0;
}

.results {
    text-align: center;
    padding: 20px;
    margin-top: 20px;
    background-color: #e3f2fd;
    border-radius: 4px;
}

.correct {
    color: #2ecc71;
    font-weight: bold;
}

.incorrect {
    color: #e74c3c;
    font-weight: bold;
}

.explanation {
    background-color: #f1f1f1;
    padding: 10px;
    margin-top: 10px;
    border-radius: 4px;
    font-style: italic;
}

/* Debug styling */
.debug-info {
    background-color: #ffeeee;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ffcccc;
    border-radius: 4px;
}


/* Make sure all questions are visible in various screen sizes */
@media (max-width: 768px) {
    .container {
        width: 95%;
        padding: 10px;
    }
    
    .question {
        padding: 10px;
    }
    
    /* Ensure questions are not hidden on mobile */
    .question:nth-child(n) {
        display: block !important;
    }
    
}
</style>
</head>
<body>
    <div class="container">
        <header>
            <h1>C Programming Quiz</h1>
            
            
        </header>
        
        <?php
        error_reporting(E_ALL);
        ini_set('display_errors', 1);
        
// Database connection
$servername = "localhost";
$username = "root";
$password = "zia2004#";
$dbname = "Quizs";


// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);


// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Process form submission
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['submit'])) {
    $score = 0;
    $total_questions = 15;
    $results = array();
    
    // Get the correct answers from database
    $sql = "SELECT question_id, correct_option FROM cpp_questions";
    $result = $conn->query($sql);
    
    $correct_answers = array();
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            $correct_answers[$row["question_id"]] = $row["correct_option"];
        }
    }
    
    // Check answers
    foreach ($correct_answers as $q_id => $correct_option) {
        if (isset($_POST["q$q_id"])) {
            $user_answer = $_POST["q$q_id"];
            if ($user_answer == $correct_option) {
                $score++;
                $results[$q_id] = true;
            } else {
                $results[$q_id] = false;
            }
        } else {
            $results[$q_id] = false;
        }
    }
    
    // Display results
    echo "<div class='results'>";
    echo "<h2>Quiz Results</h2>";
    echo "<p>You scored <span class='correct'>$score</span> out of <span>" . count($correct_answers) . "</span></p>";
    
    // Get explanations from database
    $sql = "SELECT question_id, question_text, option_a, option_b, option_c, option_d, correct_option, explanation 
            FROM c_questions ORDER BY question_id";
    $result = $conn->query($sql);
    
    if ($result->num_rows > 0) {
        echo "<h3>Review:</h3>";
        while($row = $result->fetch_assoc()) {
            $q_id = $row["question_id"];
            $status = isset($results[$q_id]) && $results[$q_id] ? "correct" : "incorrect";
            
            echo "<div class='question'>";
            echo "<h3>Question " . $q_id . ": <span class='$status'>" . (isset($results[$q_id]) && $results[$q_id] ? "Correct" : "Incorrect") . "</span></h3>";
            echo "<p>" . $row["question_text"] . "</p>";
            
            $options = array(
                'a' => $row["option_a"],
                'b' => $row["option_b"], 
                'c' => $row["option_c"], 
                'd' => $row["option_d"]
            );
            
            $correct_option = $row["correct_option"];
            $user_option = isset($_POST["q$q_id"]) ? $_POST["q$q_id"] : "";
            
            foreach ($options as $key => $value) {
                if ($key == $correct_option) {
                    echo "<p><strong>Correct answer:</strong> $value</p>";
                } else if ($key == $user_option && $key != $correct_option) {
                    echo "<p><strong>Your answer:</strong> $value</p>";
                }
            }
            
            echo "<div class='explanation'><strong>Explanation:</strong> " . $row["explanation"] . "</div>";
            echo "</div>";
        }
    }
    
    echo "<a href='" . $_SERVER['PHP_SELF'] . "' class='submit-btn'>Take Quiz Again</a>";
    echo "</div>";
} else {
    // Display the quiz form
    echo "<form class='quiz-form' method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>";
    
    // Get questions from database - ensure we're getting all questions
    $sql = "SELECT * FROM c_questions ORDER BY question_id";
    $result = $conn->query($sql);
    
    if ($result && $result->num_rows > 0) {
        // Debug output - show how many questions were found
        echo "<!-- Found " . $result->num_rows . " questions -->";
        
        while($row = $result->fetch_assoc()) {
            $id = $row["question_id"];
            
            echo "<div class='question'>";
            echo "<h3>Question $id</h3>";
            echo "<p>" . $row["question_text"] . "</p>";
            echo "<div class='options'>";
            echo "<div class='option'><input type='radio' id='q{$id}a' name='q$id' value='a' required><label for='q{$id}a'>" . $row["option_a"] . "</label></div>";
            echo "<div class='option'><input type='radio' id='q{$id}b' name='q$id' value='b'><label for='q{$id}b'>" . $row["option_b"] . "</label></div>";
            echo "<div class='option'><input type='radio' id='q{$id}c' name='q$id' value='c'><label for='q{$id}c'>" . $row["option_c"] . "</label></div>";
            echo "<div class='option'><input type='radio' id='q{$id}d' name='q$id' value='d'><label for='q{$id}d'>" . $row["option_d"] . "</label></div>";
            echo "</div>";
            echo "</div>";
        }
        
        echo "<div class='button-container'>";
        echo "<button type='submit' name='submit' class='submit-btn'>Submit Answers</button>";
        echo "</div>";
    } else {
        echo "<p>No questions available. Error: " . $conn->error . "</p>";
    }
    
    echo "</form>";
}

$conn->close();

?>
    </div>
    
</body>
</html>