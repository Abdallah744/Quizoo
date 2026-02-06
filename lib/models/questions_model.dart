class QuestionsDataModel {
  String question;
  Map<String, bool> answers;
  QuestionsDataModel({required this.question, required this.answers});
}

List<QuestionsDataModel> listOfQuestions = [
  QuestionsDataModel(
    question:
        "A flashing red traffic light signifies that a driver should do what?",
    answers: {
      "stop": true,
      "speed up": false,
      "proceed with caution": false,
      "honk the horn": false,
    },
  ),
  QuestionsDataModel(
    question: "A knish is traditionally stuffed with what filling?",
    answers: {
      "potato": true,
      "creamed corn": false,
      "lemon custard": false,
      "raspberry jelly": false,
    },
  ),
  QuestionsDataModel(
    question: "A pita is a type of what?",
    answers: {
      "fresh fruit": false,
      "flat bread": true,
      "French tart": false,
      "friend bean dip": false,
    },
  ),
  QuestionsDataModel(
    question:
        "A portrait that comically exaggerates a person's physical traits is called a what?",
    answers: {
      "landscape": false,
      "caricature": true,
      "still life": false,
      "Impressionism": false,
    },
  ),
  QuestionsDataModel(
    question: "A second-year college student is usually called a what?",
    answers: {
      "sophomore": true,
      "senior": false,
      "freshman": false,
      "junior": false,
    },
  ),
  QuestionsDataModel(
    question:
        "A student who earns a J.D. can begin his or her career as a what?",
    answers: {
      "lawyer": true,
      "bricklayer": false,
      "doctor": false,
      "accountant": false,
    },
  ),
  QuestionsDataModel(
    question: "A triptych is a work of art that is painted on how many panels?",
    answers: {"two": false, "three": true, "five": false, "eight": false},
  ),
  QuestionsDataModel(
    question:
        "According to a famous line from the existentialist play 'No Exit' what is hell?",
    answers: {
      "oneself": false,
      "other people": true,
      "little made large": false,
      "hued in green and blue": false,
    },
  ),
  QuestionsDataModel(
    question:
        "According to a popular slogan, what state should people not 'mess with'?",
    answers: {
      "New York": false,
      "Texas": true,
      "Montana": false,
      "Rhode Island": false,
    },
  ),
  QuestionsDataModel(
    question:
        "According to a Yale University study, what smell is the most recognizable to American adults?",
    answers: {
      "tuna": false,
      "laundry": false,
      "popcorn": false,
      "coffee": true,
    },
  ),
];
