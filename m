Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797873817;
	b=pXFCuC71fzX7SVeRlZ6mQWSJAgO5KJR2FHfM8Lkrfj/h5k/UpqOU5HO01wGtUPBt71QU
	 LD7ImoBlYtVn0ssYK+87gVzcHOVofCy573jbF2rarO7wY0/vVPqJr0PMxxhjrU7VbMSEF
	 0mi/Es1G1AGHznL8zQfLRQ04s/JxrKYuKWYhhJh5MdX6CE6U3PydqsCpL/6IoOLNLT4il
	 ghE21zEceGx5qcyC8VueJwExVhnJfcxkfM3SMy5yyR5fru1jx76e0q4ebh6FB1E05ehGE
	 1NJ7u1FvsCPSwQlUF39EJd+7dWRKTLcpq50LHtIKLXJV67QaEBEp9edp5k4wx8ctESA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
	b=Nwg5rZK+4ZbZWEDiIBRsn+PvIs/4c/GVqXDWzws/kvE+vsnFH7lISPevgZGKWmCz1QtV
	 kFUe7LWOSoyc7XL5NC+MQ4txm7t5QMwO16uvbi5HnN4JNYq4dTC4uhqMhnCW2HeYlksbL
	 4IpMAsZ1TfpIwd/lWRVAHr/rwH4tta3+uSVTaqCOqxB0OHlEZN04UjYi2+ONExURi7R13
	 CraL5jqLTkF/TVAbJy8Z+xHC//6OckBLOzVEdN7YuB6mmTDVpf3U/AlChnb3OoiHI4JLs
	 vy92TxVKbAZyxr95oNggd6pr82Ug38iRWctq+xA7kEAtsWIxAWYlNpJTCXg7U1DGDeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="SE/XU+FL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3253F60BBC15
	for <keyrings@vger.kernel.org>; Mon, 21 Dec 2026 17:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3253F60BBC15
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SE/XU+FL
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b471f641e1so67791fa.1
        for <keyrings@vger.kernel.org>; Mon, 21 Dec 2026 09:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797873815; cv=none;
        d=google.com; s=arc-20260327;
        b=Xbrq8gnHE3Uqt/qPGOg9CJK2beZHI9gYzVMrY4teKgCin+k1QqfCEMKawnfHVXohGI
         lIHFYLjiu1v083saHboCw+y0fVUknWz6eNU9MHb1k+kEjvrLe5s5IVsN3TfdXXMj+xNA
         DYpNcVZwS44wNtur6rIi+cS7l/uje7Nc0L73NOx/odbVNGarCnQ5Jut6Qap8iuWiQ8+e
         50g/f6hvXDQDAyHYp7FU0T0JFBYJNWP4qEzbPgtfJGp+V/I8gz6dL6pPdqp1AHrU0XWh
         wMQ1X6UiwfwkIIW27b73vWFJlKgDFa7nrDjlXc3C96FyI2s085TFgqFpFfSjNgKRDqqW
         FqwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        fh=SPtDK4dXN+mp6Yhr9H7Lkqi5zqOVN5+hNsdLRLm7OPU=;
        b=mYOoJp3JOI7+e2BHlHYrJ/RM2uLOeWrSfteVDcpK6hQiFMZEYRbGr3eHmCz4l7xrss
         08OZnWBqf/z/LD14Y3wczV6dsaOAwO83c+YWhAKCxUM+4CUnAlo67MqLzo1igrVUHtMg
         SUd0FRL+EDCmOgoNSKQDvktZqrnyWMWlbtyAg36ehC+sgn5I+kvspgvmbvQfqKnULy+Z
         Gas+56n/MHkgipUikz/0T0WYJGNMIxfqGTQXKeJO/037DJ2JBXBerDTZ8RgL9lp7AluF
         iGgWNLx3x1b8WL7CnRUu2ST9UNBqTekjUXZN+nHUIAfdlvv8BNDnrvETW8fBdlj3hHer
         v1TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797873815; x=1798478615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        b=SE/XU+FL3qLhSzomfCfJ6oyUsYCGDWfvEe2aMKX6xcF/ydkXih0RvP8V5bDEdnWCj0
         xjJDItfvQhUIV7acvt37vyzZNKhJhnrj22PSfEgaVUl0HgwEXT9u3WKsXEVwawVoc3J+
         vwp1zmCu/TiAr8T3i4rwSVYvNyKIjDa16SwPCHeYHzb29iIfRZHCycET7qnhaLKVJdmY
         HjcMHFxiZ6XPjkaG1Y0/R5JUNgmeZuMkrJ0l35dCwQWasDAiW7Hbo3bT3naY4GEsFuL6
         2yx1payrGSQmw2WwLSIggyStAKyoKf5QBdl9iEB4ukY1eAsAa2ed+l5dri2wtwtBv3Uw
         EBEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873815; x=1798478615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        b=z/OJh85d4ba0GWfhOzliYEjVmCW3Tan1jTcgSA5OEhLcZ0SBEqeCQS0DKwq2OsBkDU
         ZbalQDZibmERs/8l0en6mEl059FNhuQMBIz3uHK/KESe6DduNS2LjO73qRtYmpy0FgkD
         gwqKrD+G0cazxdjLTpsJWr5XtOkyoZaiS8UNBs1GrMulKtnEDe5hK6GAleZWwSmyv3Eo
         Dt6t+Mb52u2Mff6B3Y5T0rIuEFnXwh8LzKn7N7n9Nq1DyRJLIoPpQ4Gujyn+PEyMdzXV
         in+/0RZjYhtlO3cd3VFZjISszVeRMDk8+ZEHig4TRpUzM4dQLq03posasvXq4XjXNu9i
         yCog==
X-Forwarded-Encrypted: i=1; AL+hErGStrQda1dBZ/YsIoONLSWDM67H0j8B5zV1nM/kfsnXi6NcnJm6hAyl8pNP8yj+OzlU8sfxlbHn0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPkh5uNLe5yoCWPqLQ/9cn0vR9y0tj26Q1wW+L7PgZ84CUyKX/
	S7Yjg4hYXeezTnoetIYs1zhFSAQMEt6F5aXezvtX+d432+h4xgyfiyStCUUsQKeIbnCSKXKCgKA
	GiTdZ7W/sxqDYKVw2OjgYcobejR9KbjP5hUFxr0Ja
X-Gm-Gg: AZFdTZcD9aQhttIAZLgC72gNSULGglDpSE01GgOsnHYwfUeVJzuyzJd8UB55O4KjOU8
	xnJN8MO1zli7yCxw+Yy75Khq3zyfatYTcTf3By+V5Ju/K71EHi1HajZIFs08i1YGWB/3Mx2lJQs
	GYPyMxlfuapoDzZbAlYdp2nUuofdVoUWIr2cmzCVEuMUA3CXgid8EDepvHbowFj+O/3dlFHZRqO
	J03rEnvBQLCURsY17jsRivwP1YHGDiOzvGbmF6bxTRBxp5gzAGenqyXaskQo4WcOTUZo5v6zKyh
	4Wqi+z6UNOhJH/ugzY+X6EzmJZpdbjROvU7vHbV/g010M5tCNLasYj1PR9QqhyeoBRbPJON9woZ
	ux76Xd5aUwuxB2+aTGUJpw0p8cwn4mf/NHO9B7Qy7Lv0lnEVjy5mkQKg=
X-Received: by 2002:a05:651c:1511:b0:3b3:aac0:3d0f with SMTP id
 38308e7fff4ca-3be72227d44mr20585691fa.14.1797873814813; Mon, 21 Dec 2026
 09:23:34 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org> <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
 <ayiJ2TSMqSwcV6EK@hallyn.com>
In-Reply-To: <ayiJ2TSMqSwcV6EK@hallyn.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 21 Dec 2026 09:23:22 -0800
X-Gm-Features: Aa3M54omU60SIZljCKzSr9-XO1s6r0ZfXrJZnDju2ENU-4xCY4q4ieRzXWSJW5Y
Message-ID: <CALCETrVQo=kNk20-RHST3hfOpvk89=hfEh8G8EfbS17PX-VnPA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Kees Cook <kees@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	"Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:07=E2=80=AFPM Serge E. Hallyn <serge@hallyn.com> =
wrote:
>
> On Sat, Dec 19, 2026 at 10:46:05AM -0800, Andy Lutomirski wrote:
> > On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wr=
ote:
> > >
> > > I think you're right about the hooks. NNP needs them because an LSM p=
olicy
> > > may rely on it, but nobody can rely on a new flag that's documented t=
o
> > > go away with the next user namespace.
> > >
> > > I'd want two things from it:
> > >
> > > - A name and a prctl() of its own, so that nobody takes it for NNP by
> > >   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
> > >   would keep reporting only NNP.
> > > - It doesn't count where we ask for NNP today, as in seccomp, Landloc=
k,
> > >   and io_uring.
> >
> > I think this latter one may almost completely defeat the purpose.
> >
> > I thought about all this yesterday and overnight, and here's a sort of
> > philosophical answer in the form of a counterfactual scenario:
> >
> > Suppose we we back in time (or had enormous staffing or, um, enormous
> > LLM resources) and we designed a spiritually Linux-like system from
> > scratch.  And we wanted to get the security model right, remembering
> > all the lessons from the last few decades.  I bet we would settle on
> > something where exec (or spawn) just starts a process and does nothing
> > that that a process couldn't do itself.  The evolution of a task's
>
> I haven't read this thread in enough detail, but felt I should point out
> that this idea flies in the face of "type enforcement" in systems like
> selinux, a well thought out and studied system where the new execution
> domain very much is dependant on what is being executed.  Exec is in
> fact the main place where auto transitions happen.
>
> Can you be a bit more precise about what you do propose as the
> credential or privilege switching mechanism?  It sounds like you are
> suggesting that new privilege only comes in a VM or a container?  So
> once init launches something, it can never change privilege again?

No, that's not what I'm trying to say.

In my idealized model, processes/tasks would have a tree (just like in
most OSes including Linux).  But there would be two rules that Linux
does not have:

1. The ordinary spawn API never grants privilege: if task A directly
spawns task B, then task B cannot do anything that task A could not
have done.

2. The ordinary spawn API grants complete control over the child: if
task A directly spawns task B, then task A may fully control task B.

and there would be a couple features that Linux makes somewhat
awkward.  First, there would be real capability passing.  Second, the
process tree would be less entangled with terminals and such -- it
should be completely non-awkward for task C to ask task I to spawn D
where D lives in C's terminal.  And third, I'm fine with having tasks
have types, labels, etc, and even a way to attest to their labels (but
labels need to have an appropriately transitive definition here: a
task should not be able to arbitrarily label its children).

In this model, no_new_privs is basically implicit.

But I think that TE works even better than it does in Linux.  It just
feels a little different.  Let's suppose that we want to use TE to
make some rules: let's make it so that /home/user/.ssh can only be
accessed by ssh, sshd and ssh-agent.  We can make up labels for sshd,
ssh and ssh-agent.  sshd gets its label from systemd.  But ssh is
tricky.

In Linux, if I'm in bash and I do:

$ ssh host

then, with SELinux running, a transition rule gets evaluated
implicitly as part of the execve() call and, if no_new_privs is not
set, then ssh gets labeled ssh_t:user. [0]

In my hypothetical system, that doesn't work at all.  If bash is
labeled user:user/bash, then at best ssh can get labeled
user:user/bash/ssh, and user:user/bash/ssh can only do things that
user:user/bash can do, which had better not include accessing
/home/user/.ssh.

So instead bash doesn't directly spawn ssh.  Bash observes that the
user wants to run ssh and calls out to the user's service manager,
which is part of the user's TCB.  So bash says:

"Hey user:user/tcb, I'm user:user/bash.  Please run ssh host in my
terminal.  Here's the capability to launch into my terminal."

the service manager runs its AAA code and decides that this is okay.
It spawns ssh into the terminal with label user:user/tcb/ssh.  And the
MAC policy grants the appopriate access.

sshd, in contrast, can probably get its label directly as
systemd/service:sshd or something.

Notably, bash is free to set seccomp and io_uring task restrictions,
but those restrictions are not inherited by ssh, because ssh is not
actually bash's direct child.


Now we run a Linux container.  Per #2 above, it's completely fine for
a task (whatever unprivileged program decided to run the container) to
start the container tasks under completely different rules, so long as
the container itself can't do anything that the parent can't do.  If
that means that no_new_privs=3D0 inside the container, that's fine --
nothing in the container will ever gain a privilege that the parent
didn't have unless the container convinces an outside service to grant
a privilege.  (And the container can't even *talk to* outside services
without permission from the manager.)



[0] I'm pretending that ssh_t:user is the label for this particular
user's ssh client.  I imagine that selinux can do this, possibly with
extreme awkwardness.  I try to never write selinux policies.

>
> There's a strong push right now to use large centralized network
> services to hand out credentials and resources (like user namespace
> ranges) and ban setuid (or filecap) executables entirely.  I've also
> previously submitted p9auth patches, but centralized services have
> their downsides (for instance challenge in providing separation that
> TE provides) and completely lose their advantage when they become
> large, complicated, consolidated, and frequently updated.  So I'm
> curious what you're envisioning.

Did the above answer the question?

(FWIW, I really really dislike selinux, primarily because it does not
work the way


In any case, I'm not actually advocating that Linux fully implement my
dream, although I think it would be nice.  But I am trying to argue
that no_new_privs=3D1 is a bit like my dream, and this sort of
interpretation of no_new_privs=3D1 is fully compatible with running a
container that has no_new_privs=3D0 inside.  And Linux could spell that
CLONE_CLEAR_NNP | CLONE_NEWUSER.

--Andy
