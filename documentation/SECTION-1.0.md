# 1.0 Introduction

The Socialbox Specification defines a standard for decentralized communication between people, applications and
independently operated servers. It provides a common set of rules that allows different implementations to communicate
with one another, regardless of who develops or operates them.

Socialbox is not an application, a platform or a service. It is a protocol. It defines how identities are established,
how servers discover and communicate with one another, how information is exchanged, and how that information is protected.

The idea is relatively simple. people should be able to communicate with one another without having to use the same
application or depend on the same service provider. Someone using one implementation should be able to communicate with
someone using an entirely different implementation, provided that both follow the specification.

Socialbox is created in the spirit of Email on steroids. Intending to replace Email at least rather than trying replacing
everything the internet currently has to offer. What i mean by this is that instead of using the same address you'd use
for Email, you'd use the same address for Socialbox, but instead of sending messages to each other, you'd be able to
communicate with each other in a more social way, like posting on each other's boards, sending messages, or even having
a voice or video call with each other. The possibilities are endless, not all servers has to implement every feature,
but they can choose which features they want to provide and advertise their supported function sets.

## How does it work?

Every account has an address in the form of `user@domain`. The domain identifies the server responsible for hosting that
account, while the username identifies the account itself. But this is a little more than just that (You'll see why below)

Every domain operates independently. There is no central authority responsible for registering everyone, routing every
message or maintaining a global database of users. Instead, servers discover one another and communicate directly using
the rules defined by the specification.

![Communications Foundation](../images/communications_foundation.png)

For example, someone using `alice@example.com` should be able to communicate with `bob@another-domain.com` without either
person having to register on the other's server, just like Email. But here's the catch, Socialbox is not just Email, 
it's a social communication protocol, so to keep this consistent, specification defines different syntaxes for different
types of addresses, like `#chat@domain` for chat rooms, `!board@domain` for boards.

Each account has its own cryptographic identity. This identity is not tied to a particular application or server, and its
ownership is established through cryptographic keys rather than a server's database. The server hosts the account and
provides the infrastructure needed to communicate, but it does not own the identity. This immediately makes services like
WhatsApp, Telegram, and Email look like a joke, because they are centralized services that control your identity and
you have to trust them to not abuse their power, but with Socialbox, you don't have to trust anyone. Not even the server
that hosts your account. Tinfoil hat? host your own server and you don't have to trust anyone at all. You can still
talk to the outside world without having to trust them, because the protocol is designed to be secure and private.

This also means that an account can move to another server while retaining its identity. Its address may change, but
its underlying identity does not. So for example, your favorite server may go down permanently because someone didn't
like it. You can move your account to another server and continue communicating with the same people without having to
start over. You can even host your own server and move your account there if you want to.

The same idea applies to applications. Developers are free to create their own clients and servers, use whatever
programming languages and technologies they prefer, and build their own experiences around the protocol. As long as
they follow the specification, they can participate in the same network.