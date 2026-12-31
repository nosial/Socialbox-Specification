# Socialbox Specification

This project is the Socialbox specification, this project is intended to describe the specification for which Socialbox
servers and clients would use to communicate over the internet. Socialbox is an attempt to bring that kind of openness
back to social communication. Rather than creating another centralized social network, the goal is to define a common
standard that allows independently operated servers and clients to communicate with one another.

Think of it as email, but for social communication.

The idea is relatively simple. Different people can use different software, different servers, and different providers
while still being able to interact with one another. Everyone follows the same specification, so the underlying
communication doesn't depend on a particular application or company.

This also means that nobody needs to operate the entire network. Anyone should be able to build their own implementation,
can operate their own server, or develop a client that supports the specification.

Of course, decentralization doesn't magically solve every problem. Servers still need to deal with spam, abuse,
malicious users, security, and availability. Trust still matters, and people should be able to decide which servers
and users they interact with.

The objective isn't to eliminate responsibility or moderation. It's to avoid making one organization responsible for
controlling the entire experience.

I want Socialbox to be something that developers can build upon, businesses can operate, communities can host themselves,
and individuals can use without having to depend on a particular company.

Most importantly, I want the specification to remain open. It shouldn't be tied to a single implementation, programming
language, operating system, or organization. The specification should define how everything communicates, not dictate
what software people must use.

At the end of the day, Socialbox isn't about creating another platform. It's about creating the foundation for people
to build their own.

## What's Socialbox?

Socialbox is a decentralized platform for hosting social media instances, enabling users to register/authenticate on
various instances and communicate with other users or communities across different instances without relying on a
centralized server. This model aims to replace traditional services like Email, or familiar social media platforms that
people would use regularly. allowing users to create communities for private, internal, or public purposes. Users can
engage in peer-to-peer communication, even if they are on different servers.

## Why use Socialbox?

Email has been around for a long time, but it only allows us to send messages to each other but it's still great,
because it allows Alice from example.com to email John at foobar.com even if both users are on different
servers with the possibility of different features, but the underlying protocol still works to allow two users from
different servers to communicate with each other.

But take Twitter or Reddit for example, users are constrained to create their accounts or boards on that one and only
platform, if Reddit or anyone on that platform doesn't like that board, they could very well take it down and make it
inaccessible to many users. Even worse if Reddit goes down entirely! Socialbox aims to fix this to allow users to
explore the internet as it once was without being tied to a centralized service, so for example <john@foobar.com> may be
able to post on <cats@lol.com> and interact with other users that doesn't necessarily come from lol.com or foobar.com.
<john@foobar.com> may also subscribe to these channels and or boards and receive daily updates from their favorite
sources and communities.