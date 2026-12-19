Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693426;
	b=5J47G8oHu2brvLsBqCf3DMDWDlTUjOFv9R2WWFUOIbHpHXBaZOWpx0eu0q8Y16WUPtbZ
	 6tUXAoEtaz30lddxDiaCKHRtbefnhbayTpqCblWCjXCs2g7+yWd23obTuobrtZm7GVquN
	 KihcpNg/MY/YImQz3rk8EvBu4sMcilhGPnfgH+dSzcKekpHkiS2/dCWF9LZEn1ZvkbZnL
	 BdS500etN/ciy8D37iWTnV6DQV3oN3m66IfIbc6hsf/W87SzxIo4F9Hr2PTtkLdTWnC0N
	 rTC9sQQdo9OlnuwU9uajRiWx9ZjeBup7JrkLJt93chr4JKIUOccuxqUaoCFpS7d4UqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LlWYVsoS2jCfb+XcUvjrR0FIh90jw8lvEtvjJtjVzmU=;
	b=XLQCr8tcizCjomosBtsfQdcAUkDzTHbpSkBrP9UyzwJjm2pNzfatDe188NB9hiluC6XX
	 KcZ/Lvh/DIbrFWBwh0RcWrHTgir0hG1Gr6vDHxslh7UQu58Mn4lacOgUGXZKbciP7bNAm
	 +C+YbxPukL8JYDkgAQNHjjYE3OYFIAKRF3af6gsAw5mpLNrzrIsTxNPSzj4oqtj1aJuUP
	 6sHRNJ68+ex06D/jC9t1+nrM1//U94v+aIRjNIbD0fU4gV2ep9qovEsrQpbIksC872oD0
	 5LtYzcjx3TJMxH60SbaEqxj3f9dUb5lvVx6ZKHuh9/fVcZJSCYmDlOF13FmFWHmeDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOrJ8boK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984B6606A32F;
	Sat, 19 Dec 2026 15:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOrJ8boK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AA601F000D9;
	Sat, 19 Dec 2026 15:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693426;
	bh=LlWYVsoS2jCfb+XcUvjrR0FIh90jw8lvEtvjJtjVzmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IOrJ8boK8IVnlkI1mMTyrpGz3t19MbIonygvSTWyRDVkjHIzBVw7zlhalDLeLH+oh
	 n27RBcnz59JgM51dxNZUO7/IIWt6i5nKk5q8j0xbzFnIKciQFL1xW5f4hQv7AYtAZ+
	 5Ro119eTlbSwFLQ5G2uFc9KgLahlH22aND/YjQzvK1omuW9i46LEuKE4jlFTcOg0sT
	 4bDFGIH9a19KOqBFeihg8ZfGUeN7fNAQ8UhZ1C5tbB+s9Q3J2F1IZ0kaoVrlnYwzkG
	 F2e1Ms2Fj0HhXx9L0TGlA/cMwJI5dYDcEuk5/Cu+rHl2R7GqjCDphaXr/PMGGlIGcg
	 rUVx4oDlz1lpQ==
Message-ID: <sashiko-outbox-279577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 02/15] fs: add F_OFD_ADD_SEALS and
 F_OFD_GET_SEALS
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
In-Reply-To: <20261218-b4-ofd-seals-v3-2-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-2-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fs: F_OFD_ADD_SEALS and ofd_seals_known() mishandle O_PATH
  descriptors
- [Medium] security: missing SELinux and Smack file_fcntl() checks for
  OFD seals
- [Medium] fs: ofd_seals_may_add() omits fsuid and fsgid privilege-drop
  checks
- [Low] fs: ofd_seals_in_place() leaves unopenable BPF token fds
  impossible to seal
--

commit 8f658605cedba044e21d6bc7bb591e483fc582d0
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS

This commit adds per-open-file-description seals stored in struct file
along with the F_OFD_ADD_SEALS and F_OFD_GET_SEALS fcntl() commands.
In-place sealing via fcntl() is restricted to sockets, character devices,
and anonymous inodes, and requires matching opener credentials or
CAP_SYS_ADMIN in the opener's user namespace.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index d83c3f929bc61..35f4808993cbe 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c

[ ... ]

> @@ -558,6 +559,10 @@ static long do_fcntl(int fd, unsigned int cmd, unsig=
ned long arg,
>  	case F_GET_SEALS:
>  		err =3D memfd_fcntl(filp, cmd, argi);
>  		break;
> +	case F_OFD_ADD_SEALS:
> +	case F_OFD_GET_SEALS:
> +		err =3D ofd_seals_fcntl(filp, cmd, argi);
> +		break;
>  	case F_GET_RW_HINT:
>  		err =3D fcntl_get_rw_hint(filp, arg);
>  		break;

[Severity: Medium]
Should selinux_file_fcntl() and smack_file_fcntl() mediate
F_OFD_ADD_SEALS and F_OFD_GET_SEALS?

selinux_file_fcntl() calls file_has_perm(cred, file, 0) for other
per-file commands such as F_SETFL and F_GETFL, but omits both new
commands and returns 0.  A confined task without fd:use can still query
seals, or seal a shared file after setcon() preserves process_cookie.

Similarly, smack_file_fcntl() enforces MAY_WRITE for F_SETOWN and
F_SETSIG, but lets F_OFD_ADD_SEALS fall through to default and return 0
without a MAY_WRITE check.

> @@ -592,6 +597,8 @@ static int check_fcntl_cmd(unsigned cmd)
>  	case F_GETFD:
>  	case F_SETFD:
>  	case F_GETFL:
> +	case F_OFD_ADD_SEALS:
> +	case F_OFD_GET_SEALS:
>  		return 1;
>  	}
>  	return 0;

[Severity: Medium]
Is F_OFD_ADD_SEALS intended to work on O_PATH descriptors?

Because ofd_seals_in_place() only checks inode->i_mode and
IS_ANON_FILE() without checking FMODE_PATH, an O_PATH descriptor for a
character device or filesystem Unix socket node can be sealed in place
even though do_dentry_open() gave it empty_fops without opening it.

In addition, ofd_seals_known() checks S_ISSOCK(d_inode(dentry)->i_mode)
rather than verifying the file is an open socket, which misclassifies an
O_PATH descriptor to a filesystem socket node as OFD_SEALS_SOCK and lets
it accept socket-only seals.

[ ... ]

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> new file mode 100644
> index 0000000000000..66ab0e3a02f84
> --- /dev/null
> +++ b/fs/ofd_seals.c

[ ... ]

> +static bool ofd_seals_in_place(const struct inode *inode)
> +{
> +	return IS_ANON_FILE(inode) || S_ISSOCK(inode->i_mode) ||
> +	       S_ISCHR(inode->i_mode);
> +}

[Severity: Low]
Does this leave unopenable pseudo-files like BPF token descriptors
impossible to seal?

bpf_token_create() allocates an unlinked S_IFREG bpffs inode without
S_ANON_INODE and leaves inode->i_fop set to no_open_fops, which fails
open with -ENXIO.  A BPF token fd can therefore neither be reopened via
openat2() nor sealed in place with F_OFD_ADD_SEALS.

[ ... ]

> +static bool ofd_seals_may_add(const struct file *file)
> +{
> +	const struct cred *opener =3D file->f_cred, *cred =3D current_cred();
> +
> +	if (cred->process_cookie =3D=3D opener->process_cookie &&
> +	    cred->user_ns =3D=3D opener->user_ns &&
> +	    uid_eq(cred->euid, opener->euid) &&
> +	    gid_eq(cred->egid, opener->egid) &&
> +	    cap_issubset(opener->cap_permitted, cred->cap_permitted))
> +		return true;
> +	return ns_capable(opener->user_ns, CAP_SYS_ADMIN);
> +}

[Severity: Medium]
Does ofd_seals_may_add() miss privilege drops via setfsuid() or
setfsgid()?

A task that drops privileges via setfsuid() or setfsgid() still passes
this check, because cap_task_fix_setuid() only clears CAP_FS_MASK from
cap_effective and leaves cap_permitted unchanged.

That lets a lowered-privilege task irreversibly seal an open file still
used by a more-privileged child or sibling thread.  commit_creds()
checks fsuid and fsgid alongside euid, egid, and capabilities for the
same reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D2
