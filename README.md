# Angular Appointment Booking App

This project is an Angular 20 standalone application for booking and managing
doctor appointments. It provides a form to create appointments, a list view to
review booked appointments, and simple actions to delete one appointment or clear
all appointments.

The current implementation stores appointments in browser memory through an
Angular service backed by an RxJS `BehaviorSubject`. There is no backend API or
database yet, so appointment data is reset when the application reloads or the
service is recreated.

D:\Susil-Study\AngularProject\angular-app-demo

## Project Goal

Build a small, readable Angular application that demonstrates the core flow of
an appointment booking system:

- Capture patient, doctor, date, time, and reason details.
- Validate appointment form input before submission.
- Share appointment state between routed views through a service.
- Display created appointments in a table.
- Allow users to delete individual appointments or clear all appointments.
- Keep the code simple enough for a new Angular developer to understand and
  extend.

## Screeen Shots

![alt text](image.png)

![alt text](image-1.png)

## Objectives

- Use Angular standalone components instead of NgModules.
- Use Angular Router for page navigation.
- Use Reactive Forms for appointment booking and validation.
- Use RxJS for shared application state.
- Keep feature code grouped under `src/app/appointments`.
- Provide local development, build, test, and Docker execution paths.

## Technology Stack

- Angular `20.3.x`
- Angular CLI `20.3.x`
- TypeScript `5.9.x`
- RxJS `7.8.x`
- Karma and Jasmine for unit testing
- Node.js container image `node:22-alpine` for Docker execution

## Application Routes

| Route | Purpose |
| --- | --- |
| `/` | Redirects to `/book` |
| `/book` | Appointment booking form |
| `/appointments` | Booked appointments list |
| `/**` | Redirects unknown URLs to `/book` |

## Project Structure

```text
angular-app-demo/
|-- public/
|   `-- favicon.ico
|-- src/
|   |-- app/
|   |   |-- appointments/
|   |   |   |-- appointment-form/
|   |   |   |   |-- appointment-form.component.ts
|   |   |   |   |-- appointment-form.component.html
|   |   |   |   |-- appointment-form.component.css
|   |   |   |   `-- appointment-form.spec.ts
|   |   |   |-- appointment-list/
|   |   |   |   |-- appointment-list.component.ts
|   |   |   |   |-- appointment-list.component.html
|   |   |   |   |-- appointment-list.component.css
|   |   |   |   `-- appointment-list.spec.ts
|   |   |   |-- appointment.model.ts
|   |   |   `-- appointment.service.ts
|   |   |-- app.config.ts
|   |   |-- app.css
|   |   |-- app.html
|   |   |-- app.routes.ts
|   |   |-- app.spec.ts
|   |   `-- app.ts
|   |-- index.html
|   |-- main.ts
|   `-- styles.css
|-- angular.json
|-- Dockerfile
|-- package.json
|-- package-lock.json
|-- tsconfig.app.json
|-- tsconfig.json
`-- tsconfig.spec.json
```

## Important Files

- `src/main.ts`: bootstraps the standalone Angular application.
- `src/app/app.config.ts`: registers application-level providers, including the
  router.
- `src/app/app.routes.ts`: defines all browser routes.
- `src/app/app.ts`: root standalone component for the application shell.
- `src/app/app.html`: header, navigation, routed content outlet, and footer.
- `src/app/appointments/appointment.model.ts`: TypeScript interface for an
  appointment record.
- `src/app/appointments/appointment.service.ts`: in-memory appointment state
  management service.
- `src/app/appointments/appointment-form/`: booking form component, template,
  styles, and spec.
- `src/app/appointments/appointment-list/`: appointment list component,
  template, styles, and spec.
- `src/styles.css`: global styles.
- `angular.json`: Angular workspace, build, serve, and test configuration.
- `Dockerfile`: container setup for running the Angular dev server.

## How the App Works

1. `main.ts` calls `bootstrapApplication(AppComponent, appConfig)`.
2. `appConfig` provides the router using the routes from `app.routes.ts`.
3. Visiting `/book` renders `AppointmentFormComponent`.
4. The booking form uses `ReactiveFormsModule` and validates:
   - patient name is required and must be at least 3 characters,
   - doctor is required,
   - date is required,
   - time is required,
   - reason is required and limited to 200 characters.
5. On valid submit, the form calls `AppointmentService.addAppointment`.
6. The service creates an appointment with an auto-incremented `id` and
   `createdAt` timestamp.
7. After saving, the form redirects to `/appointments`.
8. `AppointmentListComponent` subscribes to `appointments$` and renders the
   current appointment list.
9. Delete and clear-all actions update the same service state.

## Prerequisites

Install these before starting from scratch:

- Node.js 22.x or a compatible active LTS version
- npm
- Git
- Angular CLI 20.x

Install Angular CLI globally if it is not already available:

```bash
npm install -g @angular/cli@20
```

Verify the tools:

```bash
node --version
npm --version
ng version
```

## Setup Existing Project

Use these steps when joining this repository as a new developer:

```bash
git clone <repository-url>
cd angular-app-demo
npm install
```

Start the application:

```bash
npm start
```

Open:

```text
http://localhost:4200/
```

The app redirects to `/book`.

## Execution Steps

### Run Locally

```bash
npm start
```

This runs:

```bash
ng serve --host 0.0.0.0 --port 4200
```

Use `http://localhost:4200/` in a browser.

### Build Production Output

```bash
npm run build
```

The production build is generated under `dist/`.

### Build in Watch Mode

```bash
npm run watch
```

This runs a development build in watch mode.

### Run Unit Tests

```bash
npm test
```

This launches Karma and Jasmine through Angular CLI. If tests fail, review the
spec files under `src/app/**/*.spec.ts`; generated specs may need to be updated
when component names, titles, routes, or templates change.

### Run with Docker

Build the image:

```bash
docker build -t angular-app-demo .
```

Run the container:

```bash
docker run --rm -p 4200:4200 angular-app-demo
```

Open:

```text
http://localhost:4200/
```

## Development from Scratch

These steps describe how this project can be recreated from a blank folder.

### 1. Create a New Angular App

```bash
ng new angular-app-demo --standalone --routing --style css
cd angular-app-demo
```

Choose CSS when prompted if the CLI asks for styling.

### 2. Add Appointment Feature Folders

```bash
ng generate component appointments/appointment-form --standalone
ng generate component appointments/appointment-list --standalone
ng generate service appointments/appointment
```

Create the appointment model file:

```text
src/app/appointments/appointment.model.ts
```

Define the appointment shape:

```ts
export interface Appointment {
  id: number;
  patientName: string;
  doctor: string;
  date: string;
  time: string;
  reason: string;
  createdAt: string;
}
```

### 3. Build the Appointment Service

In `appointment.service.ts`:

- Import `Injectable` from Angular core.
- Import `BehaviorSubject` from RxJS.
- Store appointments in a private `BehaviorSubject<Appointment[]>`.
- Expose `appointments$` as an observable.
- Add methods for `addAppointment`, `deleteAppointment`, and `clearAll`.
- Generate `id` and `createdAt` inside the service.

### 4. Build the Booking Form

In `appointment-form.component.ts`:

- Import `CommonModule` and `ReactiveFormsModule`.
- Use `FormBuilder`, `FormGroup`, and `Validators`.
- Create form controls for patient name, doctor, date, time, and reason.
- Inject `AppointmentService`.
- Inject `Router`.
- On submit, validate the form, save through the service, reset the form, and
  navigate to `/appointments`.

In `appointment-form.component.html`:

- Add fields for patient name, doctor, date, time, and reason.
- Display validation messages after submit.
- Add a submit button.

### 5. Build the Appointment List

In `appointment-list.component.ts`:

- Import `CommonModule`.
- Import `RouterLink`.
- Read `appointments$` from `AppointmentService`.
- Add `delete(id)` and `clearAll()` methods.

In `appointment-list.component.html`:

- Use the `async` pipe to read appointments.
- Render appointments in a table.
- Show an empty state when there are no appointments.
- Add delete and clear-all controls.

### 6. Configure Routes

In `src/app/app.routes.ts`, configure:

```ts
export const routes: Routes = [
  { path: '', redirectTo: 'book', pathMatch: 'full' },
  { path: 'book', component: AppointmentFormComponent, title: 'Book Appointment' },
  { path: 'appointments', component: AppointmentListComponent, title: 'Appointments' },
  { path: '**', redirectTo: 'book' },
];
```

### 7. Configure the App Shell

In `app.ts`:

- Keep the component standalone.
- Import `RouterOutlet`, `RouterLink`, and `RouterLinkActive`.
- Add a title and current year.

In `app.html`:

- Add the application header.
- Add navigation links.
- Add `<router-outlet></router-outlet>`.
- Add the footer.

### 8. Add Styling

Use component CSS files for feature-specific styles:

- form card layout,
- input and validation styles,
- appointment table styles,
- action button styles.

Use `src/styles.css` for global body styles.

### 9. Validate the App

Run:

```bash
npm start
```

Then manually verify:

- `/` redirects to `/book`.
- invalid form submissions show validation messages.
- valid form submissions create an appointment.
- after submit, the app navigates to `/appointments`.
- the appointment appears in the table.
- delete removes one appointment.
- clear all removes every appointment.
- browser refresh clears current data because storage is in memory.

### 10. Build Before Sharing

```bash
npm run build
```

Fix any TypeScript, template, or budget errors before publishing or deploying.

## Common Angular CLI Commands

Generate a component:

```bash
ng generate component feature/component-name --standalone
```

Generate a service:

```bash
ng generate service feature/service-name
```

Show available generators:

```bash
ng generate --help
```

## Future Improvement Ideas

- Add persistent storage with localStorage or a backend API.
- Add edit/reschedule appointment support.
- Prevent booking dates in the past.
- Add doctor availability and time-slot validation.
- Add search, filter, and sorting to the appointment list.
- Add route guards if authentication is introduced.
- Add stronger unit tests for service behavior, form validation, and route
  navigation.
