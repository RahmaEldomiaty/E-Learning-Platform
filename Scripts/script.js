// عناصر HTML
const buttons = document.querySelectorAll(".tab-btn");
const reviewer = document.getElementById("reviewer");
const reviewContent = document.getElementById("review-content");

// المحتوى لكل زر بناءً على id (نصوص أطول)
const reviews = {
    btn1: {
        name: "Rahma Mohamed",
        text: "I learned the basics of machine learning quickly. The examples were very practical, and the hands-on exercises really helped me understand how to apply algorithms in real-world scenarios. The course pace was perfect for beginners. I also appreciated the clear explanations of complex topics, which made it easier to grasp important concepts",
    },
    btn2: {
        name: "Mark Peterson",
        text: "The curriculum is extremely well-structured. Each module builds logically on the previous one, and the practical exercises reinforce the learning. I especially enjoyed the detailed examples and real-world applications, which gave me confidence to implement machine learning projects on my own",
    },
    btn3: {
        name: "Emily Carter",
        text: "The instructor explains concepts in a clear, engaging, and patient manner. Complex topics like neural networks and data preprocessing were broken down into simple steps. I particularly loved the hands-on examples that allowed me to practice immediately and understand how each algorithm works in practice",
    },
    btn4: {
        name: "Daniel Lee",
        text: "This course is excellent for beginners and intermediate learners. The content is comprehensive, covering both theory and practical applications. The projects and exercises helped me apply the knowledge in real-life situations, and I now feel confident tackling new machine learning challenges independently",
    },
};

// حدث لكل زر
buttons.forEach((button) => {
    button.addEventListener("click", () => {
        // إزالة الكلاس النشط من كل الأزرار
        buttons.forEach((btn) => btn.classList.remove("active-btn"));
        // إضافة الكلاس النشط للزر الحالي
        button.classList.add("active-btn");

        // تحديث المحتوى بناءً على id
        const content = reviews[button.id];
        reviewer.textContent = content.name;
        reviewContent.textContent = content.text;
    });
});