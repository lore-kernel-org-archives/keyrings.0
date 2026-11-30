Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065201;
	b=ypnBglB9etBOh/h+kndZmGEJ6aTgjXmI0BX4uAn9iVIxAF7J9EzzY/IAQN4Pt4Xkuw/s
	 DBeVVDaOYZWJ0XMI4LLAJlCcmqY8OftJrGU/ZAm4LaLhpr8Oq4EN5G6LOYDTavwl/cCTR
	 LeG+3FCnnNGYJgvPcxu60AcNviHZOC262veX9/qBlM9V8yZxagdLf+CAzDGFgXtWf+WwN
	 RPN5nmfSDV97nkNS1B3YtA1Za4dcGgjtL4OsZsSHsT9uK45zZzGgvIyhYvuBIHvALHpjr
	 0nZMcd8PyvjSr7A0GPCWDzCREQFb3oRHkM8itQjcs4OdvPIiv7yRgkKSpYAH/7NXBGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
	b=5ik6qaclUuMgNIn1DlU1kWtRna7VOsSSj56QzqYQWz3k7DYfHM6us44T0oDEDRew5iOc
	 fItj8SkUg3d9RJt4U+kP5aVqp/J2PBbLjufYj5Q0ISSYWNJyPt48Tg+Vx+vwkDJwyNp4x
	 RR59hWtKL3I5Jd3hG8E8k+3grONju04pNz8sqHZbjyx35010LPLyeVVQV7wYNC78LZ4rj
	 jLnV7YvH3lr9dNsvNohaWG5l05WntBsQqR2EMxxyDsvSymXOIPHNBO9/Gcaq5sm15berG
	 WzHVinzuRV0fc4eEwoyowd2Q7fKUPAIT7ynCTEYO3W9468jkjKxi+291dLtCc1Koz1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8451F606A338
	for <keyrings@vger.kernel.org>; Mon, 30 Nov 2026 19:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8451F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afa1c39d76so54995271fa.0
        for <keyrings@vger.kernel.org>; Mon, 30 Nov 2026 11:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065200; cv=none;
        d=google.com; s=arc-20260327;
        b=NOkcSTIMPbuEwMtOEWrl3wH2E0FLw2dTeqYV06UC/ZTyHpkFUvzAGeUJ3ZDKpTKQsz
         U02hV91VzM6S0+JzPMahXoUF6HOgdSoWCJkvbTDmVlDuet4of+IF78CdpepZR+OQtA7B
         WOzo3MEbhn1W6JqExtTTF8kPVubPZVQy3jp7tl3CypvLYVNBXB5/mCPpEoucbCIoicKZ
         iRr6q7OTDkVVgv9JaSAnNQ12x8CQ/n6do6+wvVKxl2TgTLXRJKV6PdJry4bf4ay3Izst
         RaCFbF39N5O8tyjAoBdSm3zyXIRjbBI5UeJtsfcavAJo50hej51L4zgfm1ogaO37s9CE
         J6Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        fh=f3knBsloW284irmLJtcROna7qcjuJJYsZ4zwarTWJb4=;
        b=FxCirD7fY4j5jt/VEpwXuIfod1KK3XQIqD8h/ctEArOFwq+zB8Pg6fHxZeOPlGfcpu
         664qaX6a2NsRWA/mS16FlCML0+UKT89C4AfV5fC4fIJRyIVJdu8UAmdGQmax0e0mA0e8
         /jyyGdkrBJsQ9JLKW6n/elSac3TlbZ3MvqJKeGzArY1dbAjca2kOr/ZO+wR93Msn++a9
         7vIynXL4cOlHWisijnGaam7jsHhpZG+0hBzcZj8CNXjyvDhT3HaOX9p5FTfApVsffSSQ
         l+HZVSyrF74Na0e7v/4IAIdUMfvclBdV/BFFRfHErpeO27oeyzTBpIzEQFILUxLASbEX
         WQ8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796065200; x=1796670000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=Bje+soTQMePnj9u2UBgEDCOMV8On8oeM/tsP4OqG8CL6Iue1K/eM9AkbXspN+lQJZ3
         QW9nAxsO57Pk/Pndj985fkyg6u9YusEvfAfIIYe6YmJE7YAfBONQF4RMfvob98E4sGEt
         thRGmIRQhVqNpQFpUk76Rh+nqiYB/0jNlTyZGPcmSW/bg7isMsRqBmNhnl4S8v5LFeDG
         7eiCf1irzm1L7P103YrZdiWQeFzShoX9sFnfhrL4J0JMu0SzjcUAKuVsUZAoYNVlUKin
         QX3eHwsBn3kA9N1KD2Mx2qfbAobl1dsefmiMUhyqrIxm8J0YTZmg78AGE6BnhEA03Grq
         N/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065200; x=1796670000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=jBVqa7JgELLB51hmACGiIvahsqM8yuACnvaIVsszLFv7mbb72GzdWRpe+WeFsYMA64
         LLFUBz7nMzLUhLCm8B90MxYltyJJPlzyl6KH9Yf7eByHLlmGnAU518Fghnjb+Rxxf/MO
         0xVa6GJZ0SsJUPM9reXMk3WY4YzffBBgLFpfXm7qy6oJmmfePbsBhr6BpcAU3ZeVUXSZ
         6GsSwpy52JJ8MMHAzngDepvWu6ti/FfrOd3KYQHQ8/G7Ep9IMoHLtBbChNRJne4bOfOd
         e+4ul+Ss3D9HZszux7vR8OenmC0AB+i8jrSKFbjXW03RqzepO6sebjm3BUIY0LF2YNuA
         Mq6Q==
X-Forwarded-Encrypted: i=1; AL+hErHc5DLNlny20v7jb3PzahdUtFRraSTL0aSxwFpFwVfaCgVQ6bCjSXLHm0amBDz5Hg6lrSt+8kBYTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XE9374EqwOLyqKhXAeUAmA6xu7slXtQXZVODeDSGoibGRVfYC
	CuOsQlLcGpkRqejntae+jzilBTlCX/NE0VsvSq93ECRBTrv0Nl7xd6k9jZFv9Xo6ynGR+n3P/vC
	/2Fm+iv/dtvZ4XFCaD5Gbj7h++iK+DFqC7TcXfL9A
X-Gm-Gg: AZFdTZev6ORM/WR8ZF23WnAumDGEDJkOxfwFjlzafWWwUbe3ZcsMlpHnLfl6lhwa4Iv
	fSdyuY7QdZ+eAxZ8CUsBGC9AUqy9LlHOkWaMPVkzCAbC7ignSrjIGTJh/taKS1E/4hPSwuLvO5s
	l9yg95MgCej+uAOBJoBJxmOxP36IkdlYEJi8hzKEmq+L016kiplZZhRP1biEVzf2IZiXHy7pyk4
	JjqXj2lHMGrfkAV9w5mQ9DfcZo5EI6vRBFTtZTCOuGIwJOYeh7vW2PrCO2110ofs0kAo7HN6u96
	67Ad49dxdMn2xBeZBtgrWkRpy006QTBEQe1PF8DKRD3MNRZBo+r+u437IwCVQ61+Cv5wCLt/dfZ
	TxTQ/ev/atBK0gz/IfiDj8UCZA7CZfoRJ+jZC
X-Received: by 2002:a05:6512:3f0c:b0:5bf:b22d:bf30 with SMTP id
 2adb3069b0e04-5c1bc8466b1mr12059552e87.11.1796065199611; Mon, 30 Nov 2026
 10:59:59 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
In-Reply-To: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 10:59:47 -0800
X-Gm-Features: Aa3M54r7TqyfX9Nbj1U-RY5BLpaEuHTu_WeFEQqMym5W_iCa_Jm4TZTy_nuPGHs
Message-ID: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[replying twice because this is two different logical threads]

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> > Define a whole new set of privilege bits.  As a
> > poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> > privileges - it's a crappy name but at least it's pronounceable).
> > EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> > CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> > EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> > tmpfs or overlayfs.
> > available, and that my epriv proposal captures much of this but the
> > cap_userns proposal may be too coarse-grained.
>
> I'm rather skeptical about this. It means yet another set of completely
> new bits that will have to be checked all over the tree. Some poor idiot
> (aka me) then has to keep "may use netlink at all" or "may clone a mount
> tree" meaning the same thing while the code behind it gets completely
> rewritten. So especially for the VFS part I'm very very skeptical. I
> would absolutely consider splitting various mount operations off from
> CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
> idea of what they would need to be initially. But new "attack bits"
> don't really do it for me.
>
> I don't think that plumbing a bunch of separate bits on top is going a
> good direction. I remain confused why we would go down that route
> instead of just breaking CAP_* bits into finer pieces and massaging the
> codepaths accordingly.
>

So I think there are two ways that my epriv thing is different from
cap_userns.  On reflection, I think they're actually sort of
orthogonal:

1. My proposal is completely decoupled from userns (aside from the
fact that I suggested a bit that affects userns creation).
Specifically, my bits don't have the complexity of being tied to a
userns and don't have namespace-related evolution rules.  Instead they
are simply a task-based upper bound to the privileges that may be
exercised over *any* namespace.

I like #1 - I think it makes the API simpler and it makes it easier to
reason about them.  The cap_userns proposal could be switched to work
like this, too -- there would be a cap_maximum or something, and
ns_capable would return false *regardless of namespace relationships*
if the requested permission is outside cap_maximum.  (I'm not wedded
to that name.)

2. I'm making finer grained capabilities than we currently have, and
they differ in a couple ways.  First, most of them split existing
capabilities into smaller pieces.  Second, I think it's valid in my
scheme to take an operation that currently does not require a bit,
make it start requiring a bit, and default that bit to on.  I think it
would be confusing if we added a new capability that was default-on
(included in cap_ambient, etc).  Third, I'm actually doing this with
EPRIV_TUNTAP and EPRIV_UNSHARE_USERNS.

If you have a way to deal with #2 that is tidier or more maintainable
than my proposal, I'd love to hear it -- I'm not actually thrilled by
the idea of adding a whole new kind of permission bit.  But I haven't
thought of a better solution yet.

I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
new bit using the existing capability system is straightforward.  I
suppose we could say that CAP_SYS_ADMIN also grants it, but then we
have sort of the same issue as with NNP: there is lots of existing
code, including things that will live in containers, that wants
CAP_SYS_ADMIN and won't know how to handle having only a subset of
that subset does not involve having the literal CAP_SYS_ADMIN bit set.
(Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
confused.  I even have a script that does that for reasons that I
consider to be utterly ludicrous.)
