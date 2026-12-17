Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538926;
	b=DPdGyuETeCDpFAHxj0LEfn6KMhXv5zts/5Y1tizJIK6QN9BhxHh/tyaKXFT0/W8mIcsp
	 w9DZ61Zd2yx6EaDA1+XEBxL2MRE1ln2RUgkwkRupg1+JPKxFF2vW9bBTJLIgoGzScunDf
	 UJZVGDewguh6ZofQAFr7QI/v4N/g+aI7QszWFxD9sDLboPsWfUIZF7/c6t9DSbPg5UGX8
	 4kgSnff2KuRGGO5bSOfm7W3ofyoatTFfKQtcEv1MIVpD/bv6Xg3oVwrYYoXw5TdsdxO7w
	 69sbUWizVWw3LkUG215GNeGknCS7PtP49dM8KSJzf0XBbrB7iCaG6zvouLpa5I8NhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J5ZhBdKofpYMglZtNiaIwgiKvn4BAeoAryebyd0lcbc=;
	b=nvwMHX3wP8cW0KDujJZobhn4mz5tYACIreVt1YMdBFku0JaTqad+MuGPzxb7/c7ziXhQ
	 +liKwW7dqmM5vImH8z/haMygpHdCPcnTxhCdbAr/i1wzxFlwqXwOBxG/BDzzn6NT8chGB
	 +c7AUd8R1ZMYFcQSYIfDn+ToG1GcOsRJL55OKIyHzeuQGj2b6FuGFtQBVVYC+imW4P+Up
	 Pcen/Vr8cr4WlP5N1IZxaM/kzVwgWyavhpOjUSscZV7/hDyZoH8Vib3NOffYZCiKFqBTV
	 bo+lsacij2g8r6gxTsTx2qXsC5KUtgOwKzBTfK0fJ/qZSGgvDCvq0CzppNig0fw5VDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ECb1u/rY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97546606A31D;
	Thu, 17 Dec 2026 20:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECb1u/rY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFEB01F000D9;
	Thu, 17 Dec 2026 20:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538926;
	bh=J5ZhBdKofpYMglZtNiaIwgiKvn4BAeoAryebyd0lcbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ECb1u/rYX/uTng45Y9NrJso9QclA3wyZxvfx9nSdng3fRrDjJXv96wRA37Q7LOg7C
	 mZKOcq4sjE2qA0kL0K+3SY7uNcbdHScezOeRlk6DENUIFSCV7e3qRLBYQIx5dPJsZI
	 I8YY1Kx5b2KzJwj5Nf+rinT38jKIr7bAVGa18EEaKyVIkMp8uyTe+K2DN/ZRwlP4Or
	 FDkuaSRn4S6SoRDSrkLUvCcBplfHA1ozie2mOCFt1oPC/qZ6WD17iL+EGDR1n6XtlF
	 mBCjQz3kQzcEuehgSb4BTe60UmECJfkwP5p5zWFMA92CZOfBCcHQfu8S6QyEj5kZwL
	 5TaxKHGUfuBfA==
Message-ID: <sashiko-outbox-276172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 12/15] Documentation: describe the seals of open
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
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri Slaby" <jirislaby@gmail.com>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-b4-ofd-seals-v2-12-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-12-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:22:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fs: filename_maybe_null() fast paths bypass F_OFD_SEAL_REOPEN
- [Medium] net: __sys_shutdown_sock() TCP_LISTEN check misses non-TCP
  listen states
- [Medium] fs/autofs: callers discard -EPERM from autofs_check_pipe()
- [Medium] fs: fspick() omits LOOKUP_UNSEALED on F_OFD_SEAL_BENEATH
  directories
--

commit b752e6d1cc6e5b8e401b77c4ad2ee3e9dd0523e2
Author: Josef Bacik <josef@bacik.io>

Documentation: describe the seals of open files

This commit adds user-space API documentation for open file description
seals in Documentation/userspace-api/ofd-seals.rst and links it from
Documentation/userspace-api/index.rst.

> diff --git a/Documentation/userspace-api/ofd-seals.rst b/Documentation/us=
erspace-api/ofd-seals.rst
> new file mode 100644
> index 0000000000000..c3204b6d882fa
> --- /dev/null
> +++ b/Documentation/userspace-api/ofd-seals.rst
> @@ -0,0 +1,267 @@

[ ... ]

> +- using the descriptor with an empty path, such as for ``openat()`` with
> +  ``O_EMPTYPATH``, or for ``execveat()`` or ``linkat()`` with ``AT_EMPTY=
_PATH``
> +- ``move_mount()`` of the descriptor, which would give the file another =
name
> +- ``PR_SET_MM_EXE_FILE``, because ``/proc/pid/exe`` opens the file again
> +- ``FUSE_DEV_IOC_CLONE`` of the descriptor
> +
> +``stat()``, ``readlink()`` and ``access()`` with ``F_OK`` still work, an=
d so
> +does opening the file by its name.

[Severity: Medium]
Do the empty-path fast paths using filename_maybe_null enforce
F_OFD_SEAL_REOPEN?

In fs/xattr.c, path_setxattrat() and path_removexattrat() skip
filename_lookup() on AT_EMPTY_PATH and accept O_PATH descriptors via
CLASS(fd_raw), checking only F_OFD_SEAL_META.  An O_PATH descriptor
sealed only with F_OFD_SEAL_REOPEN can still modify xattrs and ACLs.

path_getxattrat() and path_listxattrat() check no seals at all on this
path.  The same bypass affects file_getattr() and file_setattr() in
fs/file_attr.c, and move_mount() in fs/namespace.c for to_dfd with
MOVE_MOUNT_T_EMPTY_PATH.

Either these fast paths should enforce F_OFD_SEAL_REOPEN or the
exceptions should be documented here.

[ ... ]

> +- giving a pipe to autofs, which turns on ``O_DIRECT``

[Severity: Medium]
Does giving a sealed pipe to autofs actually return EPERM as documented
under Seals?

autofs_check_pipe() in fs/autofs/autofs_i.h returns -EPERM, but both
callers overwrite it: autofs_parse_fd() in fs/autofs/inode.c returns
-EBADF, and autofs_dev_ioctl_setpipefd() in fs/autofs/dev-ioctl.c
returns -EPIPE.

Propagating the error from autofs_check_pipe() would match the
documented UAPI.

[ ... ]

> +- ``shutdown()`` of a listening socket

[Severity: Medium]
Does F_OFD_SEAL_ADDR prevent shutdown() on listening sockets that do not
use TCP_LISTEN?

__sys_shutdown_sock() in net/socket.c checks sk_state =3D=3D TCP_LISTEN,
which misses families with private listening states.  On AF_BLUETOOTH
(BT_LISTEN) and AF_RXRPC (RXRPC_SERVER_LISTENING), shutdown() bypasses
the seal and tears down the shared listening socket.

Either the check needs to account for non-TCP listen states or these
families should be noted as uncovered.

[ ... ]

> +It also forbids ``mount_setattr()``, with the directory or with a lookup=
 that
> +starts there.  So a detached mount that is read-only stays so for whoeve=
r gets
> +it.

[Severity: Medium]
Can fspick() still reconfigure a read-only superblock through an
F_OFD_SEAL_BENEATH directory?

Unlike vfs_open_tree(), move_mount(), and mount_setattr(), fspick() in
fs/fsopen.c calls filename_lookup() without LOOKUP_UNSEALED.  A caller
with CAP_SYS_ADMIN in sb->s_user_ns can therefore use fspick() and
fsconfig(FSCONFIG_CMD_RECONFIGURE) to clear SB_RDONLY on a sealed mount.

Should fspick() pass LOOKUP_UNSEALED, or should this exception be
documented here?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D12
