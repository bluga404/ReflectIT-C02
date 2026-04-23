## ReflectIT - BE Task

### BE-1 Emoji Grid
1. Button State: The "Next" button must remain disabled by default. It should only become enabled once an emoji has been selected. ✅
2. Selection UI: When an emoji is pressed, its border color must change to primaryTextColor to indicate an active selection. ✅
3. Data Binding: The application must store the index of the selected emoji in a state variable. ✅

### BE-2 Verses and Songs
1. Data Seeding: Populate SongData and VerseData with Bible verses and song recommendations tailored to each universal emotion. ✅
2. Dynamic Content: Ensure that ThirdScreen displays a unique verse and song corresponding specifically to the emotion selected in the previous step. ✅

### BE-3 Reflection Step
1. Input Persistence: Capture and store user input from each step into the following variables: gratitudeText, reflectionText, selfCorrectionText, and hopeText. ✅
2. Journal Object Model: Create a Journal data object to serve as the source for history cards. The model should include the following properties: id: A unique identifier (e.g., UUID), date: The timestamp of the entry, verse, song, and content: The four text variables mentioned above (Gratitude, Reflection, Self-Correction, and Hope). ✅
