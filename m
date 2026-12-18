Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609765;
	b=sm7aRS4AzP/+tjxviaoTlKzFM/F401OCAkvz22UxHGlRywSdPXSp+sCOcQ1Zwz93SFH+
	 Iup6ObJZqWIGtAll6ILHFsECiLI2pHacge4KIqTxEGWtOb015Et5RcUaqvhJCtVOQu9WX
	 25kT71i+XWRp1lkS69/YozEvE2htYGDPnFwFH8G/3JSiuT7I5/iRvBmPQSkrdAlEvrNrX
	 SYmyrdvO1Ih0Xnf0rqxt/JK2ZEVjfwi68VS+8fM4YVRW5+jGX8bpOtUAX3t1xLJY7j4rN
	 FVaKo1eJdfuVrYxPNJdTyv7FtRP0s5p9dfXMOhbiW1BYBZNKVOo3IaBK+M89h88Kacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609765;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TcfwScESjT+frH6edyx6dfDF5qdVnjaM5UXItpVlaVY=;
	b=dQNxX2pSyRI03L4wAPjCMBfly/Vfh7G79bzgpCyPEOubKHgqbcNo4IpUM7gxmOSWD/9H
	 BIzuS26YHdSfiQS1gjlX9UN4rDsGeYnpth7RaqjxaOsVDYcZJxgPn4hELYsiDgmlByDUD
	 rPd25HvK4pVTdvtZNWrLpvExgemeCR4QdBM0b4//MlCK6fP3b10s+GdgfTMnlO/jeSgHV
	 6uR1j49FWmg2Eb6BAQw+zV1i+b2pO/M/WOLuUrDc31YzqxQEKMywLfmFImW40qdHH17XY
	 w1i8VQPZAQq6OG9gtb4rj6Mi869LWtNPwMLlThdG06GulAgctht6NwLJXPNyC5l5e7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYiqEhuj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD056606A686
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYiqEhuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B0E1F008B5
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609765;
	bh=TcfwScESjT+frH6edyx6dfDF5qdVnjaM5UXItpVlaVY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BYiqEhujqBiKPKCe3Y8nuLPMcoE+sAbxx2nTZcgNWx5VotB7+9Gw0KGvZV11aYRaD
	 x7uK8lAJUynyNSBRgubpwUmkYePaniAnPdOhnHCzin4Jzca8hURUBbcYcyeq99/A+V
	 DNyHy6bLPiGGQpsaw+BtStCP/FR1M4JcsLQMkQGCfXsgUbwKyakVajIvSVpfWgQvhN
	 VC6qx63JBlr6DxHR4LpepiGisBBOxhleFuHBjhtEUZajh0lcTEhg+hZLI9BQge6n40
	 9QXHX76z7ey3OkyT0JsKz7qmfwSTWl5SsMXp1m9fG+iSFK+96aWdHlwkmsE0bPn4c2
	 V7WsFTm+3yfDg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39d5028deso1469011e87.1
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 08:02:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFkAhxV12vzlL0BqRBXY/cxT1tm4jqYAlzvKyioWBf75vJFRY/FPTS/z5VMPdKQtN8mpaLhNgln2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHssw5FeSoDA5eDMWUtdw56aOoYnN08eL69qBJBsVHGihqCps6m
	PfbElynbWSN+yu5KcAydMUAAle2I6laNuu8hbvsgXSAEXWUvj3oumRTQHLC9gFPR4lH33bSQTje
	IZWxUFKwn+RZsWI+aP5ttR5OCOWDMmBvQ7cGCumVu
X-Received: by 2002:a05:6512:a8e:b0:5c5:6811:a1f6 with SMTP id
 2adb3069b0e04-5c56811a6b6mr1008015e87.65.1797609763804; Fri, 18 Dec 2026
 08:02:43 -0800 (PST)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io> <20261218-b4-ofd-seals-v3-2-93593b025d9b@bacik.io>
In-Reply-To: <20261218-b4-ofd-seals-v3-2-93593b025d9b@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Fri, 18 Dec 2026 08:02:31 -0800
X-Gmail-Original-Message-ID: <CALCETrWv6Pt4EODJnO8PRSwidDxEMKshE03svYTd0J-_CftRrA@mail.gmail.com>
X-Gm-Features: Aa3M54rW2m-GM60baJ9ZjOCP6U_UbPelvRgKeDzdq1zcK1RnGaJ7DuEECk-WvU4
Message-ID: <CALCETrWv6Pt4EODJnO8PRSwidDxEMKshE03svYTd0J-_CftRrA@mail.gmail.com>
Subject: Re: [PATCH RFC v3 02/15] fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-security-module@vger.kernel.org, 
	keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:13=E2=80=AFAM Josef Bacik <josef@bacik.io> wrote:
>
> A task that passes a file to another one can't say what it's for.  The
> other task can open the file again with a different mode, change its
> flags, do any ioctl, change the inode or connect a socket to something
> else.
>
> Add seals for this.  They're in struct file, so they apply to everybody
> who has the file, and nothing removes them.  fcntl(fd, F_OFD_ADD_SEALS,
> seals) adds seals to an open file, and F_OFD_GET_SEALS returns them.
>
> The next patch lets openat2() open a file that has its seals from the
> start.  That's the better way, because nobody else can be using the file
> yet.  But some files have to be set up before you can seal them.  You hav=
e
> to bind a listening socket, and do TUNSETIFF on /dev/net/tun, and the
> seals forbid both.  After that it's too late for openat2(), because you
> can't open a socket again, and if you open /dev/net/tun again you get a
> different one.

I like this a lot better.

>
> So fcntl() is only for those: sockets, character devices, and anonymous
> files like an eventfd, which you can't open at all.  For all others it
> fails with EOPNOTSUPP.

Why are chardevs on this list?

>
> Only the program that opened the file can add seals, or somebody who has
> CAP_SYS_ADMIN in the user namespace that it was opened in.  Otherwise a
> task could use them against the one that it got the file from.  And once
> the program has dropped privileges it can't anymore, because a child that
> still has them could be using the same file.  That's if it has another
> euid or egid, or fewer capabilities than when it opened the file, much
> like commit_creds() decides if a process stays dumpable.

I still find this to be rather strange set of rules.

How close to something fully workable can we achieve by instead
requiring FILE_REF_ONEREF?  That excludes io_uring using the file, and
it excludes a task that does not share the file table using the file,
but it does not exclude:

- another task sharing the file table getting file after we check
- another task using pidfd_getfd

But maybe those two don't matter -- conceptually, they approximately
either observe the file seals before the operation or after, and in
the latter case they could just as easily have observed an entirely
new OFD.

So I propose one of these three alternatives:

1. Instead of the capability / cred check, require that there be only
one reference to the file.

2. Instead of sealing in place, remove the file from the file table,
then confirm that there is only one reference, then seal it, then add
it back (and return the new fd, since it might change).

3. Reword the file ref mechanism to allow genuinely acquiring
exclusive access.  Probably not worth the complication.

--Andy
