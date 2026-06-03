# Project: Private events
https://www.theodinproject.com/lessons/ruby-on-rails-private-events

## Task
You want to build a site similar to a private [Eventbrite](http://www.eventbrite.com/) which allows users to create events and then manage user signups.

A user can create events. A user can attend many events. An event can be attended by many users. Events take place at a specific date and at a location (which you can just store as a string, like “Andy’s House”).

This project will require you to model many-to-many relationships and also to be very conscious about your foreign keys and class names (hint: you won’t be able to just rely on Rails’ defaults like you have before).

## Models
### Event
```
name
date
location
belongs_to creator (user)
has_and_belongs_to_many attendees (users)
```

### User
```
email
password
has_many events (as a creator)
has_and_belongs_to_many events (as an attendee)
```
