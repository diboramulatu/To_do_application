# To Do App

A two-screen Flutter app for adding, completing, deleting and editing tasks.
The home screen lists tasks; tapping a task opens its details. Add and edit use dialogs.

## Run

```sh
flutter pub get
flutter run
```

GoRouter handles screen navigation. Riverpod manages tasks and theme mode.
Tasks are stored in memory. To persist them, shared_preferences could store a JSON string containing the task list after each change and load it when the app starts.

## AI usage

ChatGPT assisted with reviewing my existing project against the assignment and suggested code changes for GoRouter, Riverpod, details, editing, Undo and layout. The purpose was to identify missing requirements and understand how to implement them. I need to review and test these changes before submission.
