~% Entry point: Begin the MCA eligibility checking
start :-
    write('--- MCA Eligibility Checker ---'), nl,

    % Ask for the user's name
    write('Enter your name (end with a period): '),
    read(Name),

    % Ask: Do you have a bachelor's degree?
    write('Do you have a Bachelor\'s degree? (yes/no): '),
    read(Bachelor),

    % Ask: Have you studied Mathematics in 12th or during your degree?
    write('Did you study Mathematics in 12th or degree? (yes/no): '),
    read(Maths),

    % Ask: What is your graduation percentage?
    write('Enter your graduation percentage: '),
    read(Percentage),

    % Ask: Are you an Indian citizen?
    write('Are you an Indian citizen? (yes/no): '),
    read(Nationality),

    (
        Nationality == yes ->
            % Ask: What is your category? (general/sc/st)
            write('Enter your category (general/sc/st): '),
            read(Category),
            AIU = not_needed
        ;
            % Ask: Is your degree recognized by the Association of Indian Universities?
            write('Is your degree recognized by AIU (Association of Indian Universities)? (yes/no): '),
            read(AIU),
            Category = not_applicable
    ),

    % Process and check eligibility using the inputs collected
    check_eligibility(Name, Bachelor, Maths, Percentage, Nationality, AIU, Category).

% Eligible case for Indian General category
check_eligibility(Name, yes, yes, Percentage, yes, _, general) :-
    Percentage >= 50,
    write('✅ '), write(Name), write(', you are eligible to apply for MCA (Indian - General category).'), nl.

% Eligible case for Indian SC/ST category
check_eligibility(Name, yes, yes, Percentage, yes, _, Category) :-
    (Category == sc ; Category == st),
    Percentage >= 45,
    write('✅ '), write(Name), write(', you are eligible to apply for MCA (Indian - '), write(Category), write(' category).'), nl.

% Eligible case for Foreign national
check_eligibility(Name, yes, yes, Percentage, no, yes, _) :-
    Percentage >= 60,
    write('✅ '), write(Name), write(', you are eligible to apply for MCA (Foreign candidate).'), nl.

% Not eligible: Print reasons
check_eligibility(Name, Bachelor, Maths, Percentage, Nationality, AIU, Category) :-
    write('❌ '), write(Name), write(', you are NOT eligible to apply for MCA due to the following reason(s):'), nl,
    
    % Reason: No bachelor's degree
    (Bachelor \== yes ->
        write('- You do not have a bachelor\'s degree.'), nl ; true),

    % Reason: No mathematics
    (Maths \== yes ->
        write('- You have not studied Mathematics in 12th or degree.'), nl ; true),

    % Reason: Indian General but less than 50%
    (Nationality == yes, Category == general, Percentage < 50 ->
        write('- Your graduation percentage is below 50% (required for General category).'), nl ; true),

    % Reason: Indian SC/ST but less than 45%
    (Nationality == yes, (Category == sc ; Category == st), Percentage < 45 ->
        write('- Your graduation percentage is below 45% (required for SC/ST category).'), nl ; true),

    % Reason: Foreign national but less than 60%
    (Nationality == no, Percentage < 60 ->
        write('- Your graduation percentage is below 60% (required for Foreign nationals).'), nl ; true),

    % Reason: Foreign national without AIU recognition
    (Nationality == no, AIU \== yes ->
        write('- Your degree is not recognized by AIU (required for Foreign nationals).'), nl ; true).
