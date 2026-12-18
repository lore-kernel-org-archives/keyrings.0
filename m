Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610596;
	b=4Z+v0Q0g+LXx9NYb5q0/SZqvzkSqw/BLh4kltwilE539kMBA16FxYwW+GKxkbVI9zjGw
	 o1IF6Zprr8+Aa+oI+R67U78MpPawywQSH6/LaUEsafstiMyR6NeAvmHmQJsGigk3UWq16
	 FY979kAEGV8HdgX+fQZWk+vF7afe2DBEwp4qayzrb8Hv5ATAfGhMQOjXZ06/OZgWbmq5Y
	 uYr4GJsmWA1JzSHMPGWcK3LWvxSEgU1pt7om4JmvkW1MhR/FFJQ824rC3fAGNfBABuKoD
	 O1AMCxJIXFcuq9/GwrxgJjwS5/ZmhfcCgT9F/8Q9ATwYT9Z+qz/mytg4hX+mDWWKySA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=Xjjy7fFW0UdQ2XU+6DlgkXZakvTL8JDOs6Z/U37gGC0ag6fDy6x0sz7UIxeltHoOUQSn
	 r2qVwpnLMet6XuldkgfELE7Yrx1sLLPcWvOS1RO0jMBsU0faHBJEtvD3QGAIFWiOfebyr
	 OeNGswi7ceYAkEWn6x5ggthsLyL7L3+DNgWUlk7+V0fLYXLl7/kUz5U9JCOvNszeZzfd3
	 R5YxJXhyp5i3hqzwPmXA1hAXHwAjgA5FMy32P1fqMcbQMgryU3G5hYI58Y54OkXF6wg11
	 JCEBjyfo6He/vQSDWhyci3a4b+r0sXPLMmCcx7A9UK8G3XeiatUetvz2sLHdP8/ZLvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CEE606A337
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CEE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923f3cc84f5so14254986d6.2
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=hwsapityJm02EKah63buD1A6z7xZ9Ocm7U6Pl8BbDnKCVqqeybfkh434Kxd0C53Bv6
         buxJXlXVg4Nw9D24n9lTbF57k3T8aC0SQDkwyo1qPcGgMuScbA2Fy09x9xGl19bB+tyY
         QGGAxjBWmdG3qziZg/OHU/51NBm+PGohTm24BbpnIRUzar9vB5vHkDdZJl5K/D7DNFtq
         VdCy9coUcUUhkdMEUyhcrDTIJRI4dS7ro78o5OXGUyPU5MQ3+GscMvbhAoX0R3BUWmOa
         eA8wadeDlyGUrnrJTp1vqwzaTQjErZ8HUsZvp2KdvjOt4YCD2zLTFoD/UFNjM+543t4z
         snRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=weW5xsG7qXBZXhIe5YvFqSVMC++V2VAV3dee+8hZ2M0=;
        b=FkPO8Ehr6GPDsHMTRk76rsxIccLd6fwcnZhHLIFjgasYj5rmwQvgp8KJ+0iherXMuF
         evxvaOJJrgfMBj/Xi4xCibMsP3KIKgSI29j3tO+g3JxICgfacqWUQMmzerXa5J+xxqz0
         MjE/A6EkW1eVaTKKoq47fxctxm1+2WHRiVqVPKfkSMjzp5ridzno7iLBoXyRoJr9q+k+
         6KM1/BVR5XrMf0We9n//CPrJtUKz8cEpROlyFSAbx2ooCDghNN535CzXH/m4NBzO+jhR
         2SfAYjDZ8kQtipqO6HV+dEF+ljGGawLU9HMIrdk/BlhLs/cTmCJ1bNXsQI5Cpvg9H31G
         IDwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=IFCvbzMKiQ7YS5pz7PzWAtsjf6YKmSLTNfBLtZuHeFrNDKL1EB7fHwuXNXXoiHsFio
         5A7xU3yWYy3AR7VPwYauADIyy//yK/H/fAWNTFZPiej8NYj1S7Bs3RM96n2Ok22IuvQe
         B6Fuqd/5QvNCwIhaZLI+MmQOD1lZPR68lBtakrevarS685NgAPmTyXbARorctutahL0j
         FrD0x0iJPt21CsgxtW5SBM25DqefsLV2JvAEySARUxU3BItsQYC70herXS9AehRh+oyC
         hBmVh3ZqkqnRXy0WJW5Dy/HCTcBFE06iwqnnbvQEe0Fl83/CTsmvIwV7W1PvXWHKxR1L
         x61g==
X-Forwarded-Encrypted: i=1; AL+hErFQp3RdzVxX/wg7HTm2kWlsSximtgThGaQxARB4eE5eTcgQZQEL+rFma55Gwkf61txcwbvfGeyy7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFe48nfww5CKGR6J/x83rzjZLqDBLr+Vtncfw/LYX6aoh9Zps2a
	xYELQUzva9H7MTU0NR7d1hj0pbZiSP9RVw5ypsaVXqjJVgkH2AaRedkdLFzMzWXSjxVxpwY/TuA
	tiSpO2PUMmoCkNT/4BvrjD4XlseJyeWvCuEwdqcRk
X-Gm-Gg: AZFdTZe0yKWhfwDLF9woTEiTTWq4QosIp+x4Sx4leKx2BQeb66iRVdmTfoJZrBAXD/N
	yh2u2pfrd1LRObBfzerJSlts2gh52k8tXMMJa0WyPiNiioIoD9QiXdzhr4WysI4/jhubkApzdef
	dmQP4jqCURee8Gi8b/DQ9RlgZ3lXg0Rfu5d7VQdbCGI/CzotXn8b3qI5Xm8seCCWrAXbLXttgds
	wM6M5N2yLYVYLyHQMBESpNzslihu/uyp9INy++t8N1FgmlrkE9UXbivXarAeisMLO/+7TkOBsH1
	/q+dM5J+lESPcgpx5cxKQbCC7X2aXA0yPJ4FFTtz15mmcQJ0DE/+H7YAqp/l4Ue3CZc8pYnqOW/
	ajDHgNha+sADvdRUiqx0trmvoL+6avMuUZH8FcTcZ916e+k66zEFBZ3QWvxU45exbJnvcErqeUP
	45
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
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

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
