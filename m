Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693441;
	b=dMtx8wA2uGecB3dwh/5kjLvOVe8lNXTonK34TPRkT7lkTmjG2HnLyiDxpPHbK3aur7kJ
	 P8/l5wgExzhbUGyO2/a1etQIDkdzUKfscp7igPbThdi4o/E1OckZT4XdR+uU4HAGqWFbW
	 yk/Dm72z9nXHd91rat4YRregucjM7vTkBgxB7uAWlBO4IDwqMSdS3HlfKqwC//JQn2UFL
	 nVhvdp7xr6onWgues7VsyA2VXQQzUHd1RpiYtzAK86Cij+ha8dxdZLIASFCazv/0aiWSo
	 I/ZftU2KsbK40dCPOaB95cunpSM6azSGc7FxujYunF/RkZReWVs6F4jJvehepwfyyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0HKEFgRrCs6zRIYw2lPVacoxRZsPWeSVK2xjTnYnII=;
	b=VidxDIOQgL7DOXpl9CjYRMt4MlxZV0UYqy6x6z+fulK0nkZBBMni/xECY9obP2XBrNGM
	 k49tIytNnJWFPjDi3oqUGM6Lpb18t1CFveSMsOANdf22cAJdDGvO/8ZQBGE6dWy3MlQOK
	 YsYxwEhI+jqp8DjE1i4dkl90c2xg+OgZtG9agxB9sjJE3CDN/xPgAsONeTxJXzyrYjq5l
	 Ox9Eyu6QBpw7XLRjLu6Rz7X6D4RtQhWpRjRjPWAhFGd7gh0716FbOBkJ6J8EaJpD+4Xyp
	 ihB1Hbq0Iqu5GOsXlO/uRfi5WiG8zEC8z65hdUWMVd+o+fjITKHM1u3Tb1pwVccMenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n8l/ak0X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAFE606A32F;
	Sat, 19 Dec 2026 15:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8l/ak0X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A94E1F000DA;
	Sat, 19 Dec 2026 15:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693441;
	bh=v0HKEFgRrCs6zRIYw2lPVacoxRZsPWeSVK2xjTnYnII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8l/ak0XxwtYfKtU+PjZc6FmY58FeWcvWflczMJL8rr0UEjni1jg4l3dANfVF2jIl
	 ++Zfw8ggNPsAVw1YMAwI2lY7pPuHPSPGq/zgfM0jY1RmDbwrgsZZ3Yv3LVN+8Wuvxl
	 1Dy+cbiaeuuB4+fINgWyFD6c6nSC+c1kWEOhutllnXSnjn05y792CG9aGRV530zGpg
	 y1bc5UWat3Z44/0/7OpP2YuQQqnfN9DAvZiWBCY7sSjWzqzLWaEqAYiH2b6AwO2vUC
	 dd3Du8VmzD7/9C9Gle2DZcC+3KXFNfRKzSJNBDWG0sSEFxmoyjJ8ILnLlh++XyXu9I
	 79//ec9knD+2Q==
Message-ID: <sashiko-outbox-279587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 12/15] Documentation: describe the seals of open
 files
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
In-Reply-To: <20261218-b4-ofd-seals-v3-12-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-12-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: filename_maybe_null() fast paths bypass F_OFD_SEAL_REOPEN
--

commit 2a74ca8470558fd99f7917fbf407687ceae71cfb
Author: Josef Bacik <josef@bacik.io>

Documentation: describe the seals of open files

This commit adds userspace API documentation for open file description
seals and links it from the userspace-api index.

> diff --git a/Documentation/userspace-api/ofd-seals.rst b/Documentation/us=
erspace-api/ofd-seals.rst
> new file mode 100644
> index 0000000000000..82eb274a416c8
> --- /dev/null
> +++ b/Documentation/userspace-api/ofd-seals.rst

[ ... ]

> +The seal forbids:
> +
> +- using ``/proc/pid/fd/N`` as a path, such as for ``open()``, ``truncate=
()`` or
> +  ``chmod()``, and with ``O_PATH``, too
> +- using the descriptor with an empty path, such as for ``openat()`` with
> +  ``O_EMPTYPATH``, or for ``execveat()`` or ``linkat()`` with ``AT_EMPTY=
_PATH``
> +- ``move_mount()`` of the descriptor, which would give the file another =
name
> +- ``PR_SET_MM_EXE_FILE``, because ``/proc/pid/exe`` opens the file again
> +- ``FUSE_DEV_IOC_CLONE`` and ``SIOCKCMCLONE`` of the descriptor
> +
> +``stat()``, ``readlink()`` and ``access()`` with ``F_OK`` still work, an=
d so
> +does opening the file by its name.

[Severity: Medium]
Does F_OFD_SEAL_REOPEN actually forbid all empty-path calls beyond stat(),
readlink(), and access()?

Several syscalls use CLASS(filename_maybe_null) for an empty-path fast path
that skips filename_lookup() and F_OFD_SEAL_REOPEN.  In fs/xattr.c,
path_setxattrat() and path_removexattrat() use CLASS(fd_raw) and check only
F_OFD_SEAL_META, while path_getxattrat() and path_listxattrat() check none.

Because CLASS(fd_raw) accepts O_PATH descriptors, setxattrat() and
removexattrat() with AT_EMPTY_PATH still modify xattrs and POSIX ACLs on
an O_PATH fd sealed with only F_OFD_SEAL_REOPEN, even though /proc/self/fd
fails with EPERM.

In fs/file_attr.c, file_setattr() and file_getattr() take the same
empty-path fast path without checking F_OFD_SEAL_REOPEN.  In
fs/namespace.c, move_mount() with MOVE_MOUNT_T_EMPTY_PATH checks only
F_OFD_SEAL_BENEATH on to_dfd and omits F_OFD_SEAL_REOPEN.

Should these empty-path fast paths enforce F_OFD_SEAL_REOPEN, or should
this document list them as exceptions?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D12
