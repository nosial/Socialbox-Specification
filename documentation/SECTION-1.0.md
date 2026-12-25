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
that hosts your account. Tinfoil hat? host your own server, and you don't have to trust anyone at all. You can still
talk to the outside world without having to trust them, because the protocol is designed to be secure and private.

This also means that an account can move to another server while retaining its identity. Its address may change, but
its underlying identity does not. So for example, your favorite server may go down permanently because someone didn't
like it. You can move your account to another server and continue communicating with the same people without having to
start over. You can even host your own server and move your account there if you want to.

The same idea applies to applications. Developers are free to create their own clients and servers, use whatever
programming languages and technologies they prefer, and build their own experiences around the protocol. As long as
they follow the specification, they can participate in the same network.



## Rules of the Specification

The specification defines the rules that make Socialbox possible. It covers everything from discovering another server
to establishing an encrypted session, authenticating an account, exchanging information and maintaining consistency
between devices.

These rules aren't just technical requirements for implementations to follow. They establish how Socialbox is supposed
to work, what guarantees it provides and what responsibilities each implementation has.

There are a few fundamental principles that the specification is built around:

- **Privacy:** Anything designated as private must remain private. Private messages, files and other protected
  information must only be accessible to the people and devices authorized to access them. Servers may be responsible
  for storing and delivering this information, but they must not be able to read its contents where the specification
  requires end-to-end encryption. Public information, on the other hand, is handled according to the rules defined for
  its particular function.
- **Security:** Authentication, authorization, encryption and signatures must be handled according to the cryptographic
  requirements defined by the specification. Implementations cannot simply replace required algorithms, weaken security
  requirements or skip verification because it is more convenient.
- **Identity and ownership:** An account's identity belongs to its owner, not the server hosting it. Cryptographic keys
  establish ownership and authorize actions, while servers provide the infrastructure needed to host and operate accounts.
- **Interoperability:** Every implementation must follow the same communication rules, data formats and procedures.
  It shouldn't matter whether someone is using a Java, Rust, C++ or PHP implementation. They should all be able to
  communicate with one another without requiring special arrangements.
- **Decentralization:** No single server, application or organization is responsible for operating the entire network.
  Servers operate independently and communicate with one another through the mechanisms defined by the specification.
- **Consistency:** Information exchanged between implementations and synchronized across devices must follow the same
  rules. This includes how messages are delivered, how changes are recorded, how conflicts are handled and how the
  authenticity of information is verified.

These principles apply throughout the entire specification. Whether we're talking about account authentication, private
conversations, file transfers, discussion boards or direct connections between devices, the same underlying rules apply.

The specification also defines the technical details necessary to enforce these principles. This includes the
communication formats, methods, parameters, responses, errors, data structures, cryptographic algorithms, key formats,
signatures, encryption procedures and verification requirements used throughout the protocol.

For example, a developer can implement a Socialbox server in Java, Rust, C++, PHP or any other language. They can use
different databases, operating systems and internal architectures. The specification doesn't dictate how they build
their software internally. However, they must produce and accept the same results defined by the specification.

The same applies to features. Not every server is required to implement every available feature, but any feature it
does implement must follow the rules defined for it. Implementations must also correctly advertise the functionality
they support so that other implementations know what they can and cannot do.

To make this possible, Socialbox organizes its functionality into smaller, independent components called
**function sets**. Each function set defines a particular collection of features and the rules for implementing them.

Some examples include:

- **Core:** Discovery, federation, identity, authentication, sessions, encryption, contacts and synchronization.
- **Files:** File uploads, downloads, storage, encryption and sharing.
- **Inbox:** Messaging, notifications, invitations and other forms of account-to-account communication.
- **Boards:** Discussion boards, announcement feeds, personal boards and private boards.
- **Chats:** Direct conversations, public group chats and private end-to-end encrypted group chats.
- **Proxy:** Connecting to other servers through a home server without directly exposing a device's network address to the destination.
- **Bots:** Bot accounts and their interaction with other Socialbox implementations and external communication networks.
- **Reports:** Reporting abuse, malicious content, accounts and other subjects.
- **Management:** Administrative functionality for operating and managing a Socialbox server.
- **P2P:** Direct connections between devices for voice and video calls, screen sharing and data transfer.

Some function sets depend on functionality provided by others, but they remain independently defined so that implementations can support different combinations of features.

Ultimately, the specification defines what an implementation must do, not how it must be built. Developers are free to create their own software and provide their own experiences, provided that they respect the rules and guarantees established by the specification.

## Security and Trust

One of the most important design goals of Socialbox is that users should not have to blindly trust the server hosting their account.

Ordinarily, a service provider has considerable control over its users. It can access stored information, modify records, impersonate accounts through its infrastructure or decide what information other users are allowed to see.

Socialbox takes a different approach.

An ordinary user's account is controlled by cryptographic keys that remain under the user's control. Important actions and published content carry verifiable signatures, while private information is encrypted end-to-end and can only be accessed by the account's authorized sessions.

Servers are responsible for hosting, storing and delivering information, but they are not the authority on what a user has said, signed or authorized. Those things can be independently verified.

This applies to the user's own server as well as servers operated by other people.

That does not mean servers are unimportant or that they cannot cause problems. A server can refuse service, become unavailable, enforce its own administrative policies or expose the metadata it needs to operate. Decentralization does not eliminate these responsibilities or guarantee that every server behaves honestly.

The objective is to make sure that a server's authority is limited to what the protocol actually requires it to do.

## What the Specification Does Not Define

Socialbox deliberately separates the protocol from the applications built around it.

It does not dictate how a client should look, how users should navigate an application, how information should be displayed or how a server should organize its internal database.

A developer is free to build a traditional messaging application, a social network, a community platform, an enterprise communication system or something entirely different.

The specification only defines how those applications communicate and interact with one another.

This distinction is important. The goal is not to create one application that everyone has to use. It is to create a common foundation that allows different applications to exist and communicate without being dependent on one another.

## About This Documentation

The documentation is divided into two parts: the core specification and its function-set specifications.

The core specification defines the foundation of the protocol and the rules that apply across all implementations. The function-set specifications define the additional features built on top of that foundation.

Each document is intended to be read alongside the others, since many function sets depend on functionality provided by the core or another function set.

This documentation is also accompanied by explanatory material intended to make the specification easier to understand. That material is not normative and does not replace the actual specification. It exists to explain the reasoning behind the design, describe how different parts fit together and provide additional context for developers.

Ultimately, Socialbox is intended to be an open standard that anyone can implement, operate and build upon. No particular company, application or organization should have exclusive control over it.

The protocol defines the rules. What people build with those rules is entirely up to them.