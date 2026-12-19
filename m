Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693430;
	b=gdQvyXpZvkHqX8ZRsPfx5o4IXjfS3YjWCPSkVqHcbJtsUblogcRVN6WweA15spgeNMh4
	 /MpgnwUjcpZAKV1id+c5a5+Pvkf6RtcML5FBSK+7z7nJdkfIEgGdpvcTXpk8x0eWvamMX
	 hTUxI/XiRSPiS4gX2jd9adz8rwmTaCYlOarjfG2AFWX2FRtBi7F5NqilaU4Byg4ddOyew
	 TERQbvxEB3kmXXcsPet7KYpcbhUv0ME2uMv3Bglnvj2U6mexydG16yo97oo04oS1I8sUd
	 fpG7b/VvxRx+t23YKckV4NUWH/GMf18aKq+YfqqLcwYNKp1lgKDvzcLLEutG3rikgeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vwPXTx2pr03/WcaAzWNtTm2c3Bdbzbpf9sGQ/3m89Mo=;
	b=Y+bAWJZ8zZ3PzwOwMl2v0KprCJPVu3X/00ZVG0AdW/K7ZxqtV4wENIvDIqWBt4yFAYC3
	 dvY/kkQOMuQbWFj0md1N+NasAS9TJwJfjfvCR72p/EFUFHqOE7RXFokXF/dbOJfmJskem
	 h1HiuoU+gRCrRVqijPG6/TpMUqGZPlAhapslyfBhXIiXvHH+f3svE+pkj0yekG9zU7IUB
	 RO0DDpNPwVLh7538EEXGShh/C16TA0GDpfhq0UtYyQFhCg7E/Epqf72lwk042bkM6fH7h
	 10t/xCW6Qhh/dNsTTTHDtdaVT2W+tQewX0+MYPmhevTt1cqsnsf4mWu4RbJh+56iExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKvXVSjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1664E606A32F;
	Sat, 19 Dec 2026 15:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKvXVSjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91C4E1F000DA;
	Sat, 19 Dec 2026 15:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693429;
	bh=vwPXTx2pr03/WcaAzWNtTm2c3Bdbzbpf9sGQ/3m89Mo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aKvXVSjlEhVTg7SvsbyxybyVkk49nbARX9dKcCXh6JOBZf4HA6kB+BRj505GxVytz
	 Wunpjdsvy6klfAk1s+8jH/Pg9w/45lwViAyUUuKr7bfN8Lsvp678lo81itiN4o1sNI
	 7ATli+N3D7vfv+INsdFNZJJhyjnw+8XkZW9mN798WvQa/8IiFY7U/QT2F5uESehkY2
	 T2AwZsXQ6SPYWs4TTHCy/9vmZTzySOknYOUyigiW6lxDccZhEV0rdkt/3PyxES78II
	 cfgP4QMBuJDEfU4G9SSnZFV+gbR83o2ls3L/I1NH5mYMAb4gt4TC1IgyPBY1ew9wrm
	 isuLsOBV1g/hA==
Message-ID: <sashiko-outbox-279579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 04/15] fs: add F_OFD_SEAL_REOPEN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261218-b4-ofd-seals-v3-4-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-4-93593b025d9b@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:17:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] fs: NULL inode dereference in ofd_seals_known() on
  nonexistent openat2()
--

commit f5ae6da062707f83e07a2c4a43edd33dfcbc3716
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_REOPEN

This commit adds the F_OFD_SEAL_REOPEN open file description seal to prevent
reopening a file via /proc/self/fd, empty-path lookups, move_mount(),
FUSE_DEV_IOC_CLONE, SIOCKCMCLONE, or PR_SET_MM_EXE_FILE.  It enables
F_OFD_SEAL_REOPEN in OFD_SEALS_FILE and automatically adds it whenever other
seals are set.

[ ... ]

> diff --git a/include/linux/ofd_seals.h b/include/linux/ofd_seals.h
> index 330dd5f2c8e97..da740e08e528a 100644
> --- a/include/linux/ofd_seals.h
> +++ b/include/linux/ofd_seals.h
> @@ -6,8 +6,11 @@
>  #include <linux/fcntl.h>
>  #include <linux/fs.h>
> =20
> -/* The seals that each kind of file takes. */
> -#define OFD_SEALS_FILE		0
> +/*
> + * The seals that each kind of file takes.  A directory takes none, beca=
use
> + * openat(fd, ".") gives a new open file that would not have them.
> + */
> +#define OFD_SEALS_FILE		F_OFD_SEAL_REOPEN
>  #define OFD_SEALS_DIR		0
>  #define OFD_SEALS_SOCK		OFD_SEALS_FILE

[Severity: Critical]
Can enabling F_OFD_SEAL_REOPEN here trigger a NULL pointer dereference in
ofd_seals_known() when openat2() is called on a nonexistent path?

With OFD_SEALS_FILE non-zero, openat2() with O_RDONLY and
seals =3D F_OFD_SEAL_REOPEN now passes build_open_flags() and reaches
do_open().  For an uncached nonexistent path, non-RCU lookup installs a
negative dentry in nd->path, and do_open() calls ofd_seals_valid() before
may_open() checks for a NULL inode:

fs/ofd_seals.c:ofd_seals_known() {
	if (d_is_dir(dentry))
		return OFD_SEALS_DIR;
	if (S_ISSOCK(d_inode(dentry)->i_mode))
		return OFD_SEALS_SOCK;
	return OFD_SEALS_FILE;
}

For a negative dentry, d_is_dir() is false and d_inode(dentry)->i_mode
dereferences NULL, allowing an unprivileged local user to crash the kernel.
Skipping ofd_seals_valid() on a negative dentry (or checking it after
may_open() rejects a NULL inode with -ENOENT) would avoid both the crash
and misreporting -EINVAL instead of -ENOENT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D4
