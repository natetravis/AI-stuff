"""A Riddle Game"""

import from byllm.llm { Model }

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

def generate_riddle() -> str by llm();

def check_answer(answer: str, riddle: str) -> str by llm();

walker RiddleGame {
    has answer: str;

    can start with `root entry;
    can play_riddle with round entry;
}

node round {
    has riddle: str = generate_riddle();
}

with entry:__main__ {
    root spawn RiddleGame("fire");
    root spawn RiddleGame("shadow");
    root spawn RiddleGame("time");
}
