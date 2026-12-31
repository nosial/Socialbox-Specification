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

## The Birth of the Internet

Since the birth of the internet, the internet was designed to be a decentralized network of computers that can
communicate with one another, allowing people to share information and communicate with one another. Computers could
also share their resources with one another, allowing people to share their files and data with one another.

In October 1992, the U.S. Congress passed the [Scientific and Advanced-Technology Act](https://www.congress.gov/bill/102nd-congress/senate-bill/1146)
that allowed the National Science Foundation (NSF) to lift restrictions on commercial use of the internet, allowing
the internet for commercial purposes. This led to the rise of the World Wide Web, this created the good the bad and the
ugly of the internet.


### The good

Innovation, that's a human trait. The internet opened up a new world of possibilities for people to create new things and
share them with the world. This led to the rise of technologies that people still use today, such as email, instant messaging,
and social media. People created and shared their ideas with the world, allowing people to learn from one another and
build upon each other's ideas. Open source software was created out of not only a necessity but to also allow the
internet to advance, eventually we built our whole lives around the internet, and we still do today.

It's not necessarily a bad thing, but the internet has become a tool for people to communicate with one another just as
any other tool or service humankind has created or used in the past.


### The bad

The birth of the internet was only the beginning, initially reserved for academic and research purposes. The bill
passed by the U.S. Congress didn't leave any choice but for the internet to be used for commercial purposes. While
this choice isn't necessarily the death of the internet, it was rather the beginning of the wild west people
remembered from the early days of the internet.

The problem was, the more popular a service became, not only did more people use it but there was more opportunity for
businesses to profit from it. This isn't necessarily a bad thing. Businesses need to make money to operate, and providing
a service comes with costs. The problem started when the service itself became more important than the people using it.

Over time, companies began building entire ecosystems around their services. Instead of simply providing a way for people
to communicate, they wanted to control the platform, the users, the data, and ultimately the experience. The more people
used a service, the harder it became to leave it. Your friends were there, your conversations were there, your content
was there, and moving somewhere else meant leaving all of that behind.

What was originally a network of independently connected computers slowly became a collection of centralized platforms.
People no longer communicated through open systems as much as they communicated through services owned and operated by
individual companies.


### The ugly

Centralization introduced a number of problems that we still deal with today.

Privacy became a business model. Personal information, conversations, interests, and online behaviour became valuable
resources. Companies started collecting as much information as they could, often with little transparency about how that
information would be used.

Control became another problem. When a company owns the platform, it also decides who gets to use it, what can be
published, what gets removed, and how people are allowed to interact with one another. These decisions aren't
necessarily wrong, and moderation is important, but putting that much control in the hands of a single organization
creates an obvious problem.

What happens when that organization changes its policies? What happens when a service shuts down, gets acquired, or
decides that your account is no longer welcome? What happens when an entire community loses access to the platform it
has spent years building?

You're left with very little control over something you helped create.

The same centralization also creates attractive targets for attacks. A vulnerability or outage affecting one major
service can impact millions of people. A compromised database can expose enormous amounts of personal information.
An organization that controls millions of accounts becomes a very valuable target.

The internet was supposed to make communication independent of any particular organization. Instead, we built much of
our online lives around organizations that can decide whether we're allowed to participate.

That doesn't mean everything about modern services is bad. They've made communication easier, introduced technologies
we couldn't have imagined before, and connected people across the world. But convenience has come at a cost, and I
think we've become too comfortable accepting that cost.



## What are we trying to solve?

I don't think the solution is to get rid of social media, messaging services, or the companies that provide them.
These services have a place, and there is nothing inherently wrong with providing a product that people enjoy using.

The problem is that communication shouldn't depend on everyone using the same service.

Email is a good example of what I believe the internet got right. You can have an email address with one provider and
communicate with someone using an entirely different provider. Neither company needs to own the other person's account,
and neither needs permission from the other to communicate.

You aren't required to use Gmail just because someone else does. You can choose your provider, host your own mail server,
or use another service entirely. As long as both sides follow the same standards, they can communicate.

This is the kind of fundamental freedom I believe social communication should have.

Imagine if social media worked the same way. You could have your own identity, choose where it's hosted, and
communicate with people regardless of which service or server they use. You wouldn't need to create another account on
a different platform just to interact with someone.

Your identity wouldn't belong to a particular application, and your ability to communicate wouldn't depend on a single
company's continued existence. I love using services like Telegram, I hate using WhatsApp and Email because of how
bad of an experience they are. Not to mention that I'm always stuck with the idea in the back of my head that someone,
out there could be reading my messages. or one day decide they don't personally like me and take away my ability to
communicate with others, or worse. I don't want to be at the mercy of a single company.


# License

This project is licensed under the GNU General Public License, version 2. See [LICENSE.md](LICENSE.md) for the full text.
