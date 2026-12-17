Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538910;
	b=nQSVFdqfeQv44tXNAwN78CluA9h2yEgctW2/DWwvBXn1xVH2Yf9Lxkxbs8NksnU3Thag
	 nLfXVDilFL1+c/CcX49BLiPMt39SVSRcdZ1akprsTes4LnIumUn7+sQhEvqT3NFfghd1g
	 pEETs0r3UNP86XuQG9rNRrlVokUEs05C0Xki2qodr+7VlVqHxxnvjRSvpwZhTHK5nphZo
	 k3EZLoUTgTIbsmr0stky+/mn79/PihwWGASJE1aJ/mzT4hP9PlmT1mU03C+Mo96NzRzV0
	 UfVAQEZ1PR4uynf436yTWbIGHbLb/pmedJsDyvq47+vBXoS6a+z3A6EaQ2VvL6DHdog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AVpvXPAMRTT4MnQxPLQxOXMSfYkQ20IETA9ms/YRP1E=;
	b=fyMG8tpSWmQbp30LhSWAFoFXFWqmsp/i1rHnBSmsZYuk+6e6A6wvQDyNmUzuqNk4Vdma
	 wJDsbgQ6d3RBiymnbJjSxBeN95Hwo3KGYhptv4SKgrL6oRZNz/v0CaUyaYXVKNRKVn/7l
	 D2Pq92i3Pc8NfKbhUtqRjxQbVC6Nly0CVKW8VT7oCaQKjVV9E9zhfOJl1xxUnaLSYUBLR
	 9QT1zCiBQCZRxfukegYHMiV4DJybq+CjrMOi3yF6dvRPz6sXj9fsM016XMu82cTSUEWXJ
	 aOqJ1fC4A8p4pwqKsV6yvRt2yJ5znj1wr5NoRitcdHOx+jjHwR4BWIbxub4TludEIVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3v8xbe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589A2606A31D;
	Thu, 17 Dec 2026 20:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3v8xbe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D2E1F000DA;
	Thu, 17 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538910;
	bh=AVpvXPAMRTT4MnQxPLQxOXMSfYkQ20IETA9ms/YRP1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3v8xbe3Q8vILbnhwMSI5UBRrL/acsypMBt2GfSC2ouTPKvDmakS0HJQHiGfvFLva
	 NJm9pXftD6x7Pil14kGqDCiqTAEDT5tkeyr06Ewo8ijTZaUWVtF9m3gzbcQBn9186b
	 0WoMLcr4RzITHPWgX/t5okrX547taiTg2D73FH3+Pp3iWYnLn17lFV9SyIMO6t/dYN
	 IoTfXdZveqXLLcmAE1uC/MaomiH54cz5+WevlR1LFgkkuSs3RuC8MuS1U+Uw/lgMaT
	 NNkr0A9FD7aMe2iFGeRqAk97Iy/F3IQMskp3+XGrxUPdFRdp8sYz0dkW7nMtoHOLob
	 ozSgW/aUsPn9A==
Message-ID: <sashiko-outbox-276163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 03/15] fs: add F_OFD_SEAL_REOPEN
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
In-Reply-To: <20261216-b4-ofd-seals-v2-3-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-3-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fs: F_OFD_SEAL_REOPEN bypassed via /proc/pid/exe and
  PIDFD_GET_EXE
- [Medium] xfs: XFS_IOC_FD_TO_HANDLE bypasses F_OFD_SEAL_REOPEN check
- [Medium] net/kcm: SIOCKCMCLONE bypasses F_OFD_SEAL_REOPEN in
  kcm_ioctl()
- [Low] fanotify: missing F_OFD_SEAL_REOPEN check in
  fanotify_find_path()
--

commit 749b5bb392407c93baa65198e6f14602e6c92f74
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_REOPEN

This commit adds the F_OFD_SEAL_REOPEN open file description seal to prevent
reopening a sealed file via /proc/self/fd, empty-path lookups, move_mount(),
FUSE_DEV_IOC_CLONE, or PR_SET_MM_EXE_FILE.

> move_mount(), FUSE_DEV_IOC_CLONE and PR_SET_MM_EXE_FILE don't do a lookup,
> but can also lead to another open file, so they check for it too.

[Severity: Medium]
Should XFS_IOC_FD_TO_HANDLE in fs/xfs/xfs_handle.c:xfs_find_handle() also
check F_OFD_SEAL_REOPEN?

When cmd is XFS_IOC_FD_TO_HANDLE, xfs_find_handle() copies fd_file(f)->f_pa=
th
directly without a path lookup or a file_sealed() check.  An unprivileged
caller can invoke XFS_IOC_FD_TO_HANDLE on any other XFS fd with hreq.fd set
to a sealed descriptor to extract its handle (even if F_OFD_SEAL_IOCTL is
set), whereas name_to_handle_at(AT_EMPTY_PATH) and XFS_IOC_PATH_TO_HANDLE on
/proc/self/fd/N both fail with -EPERM.  A holder with CAP_SYS_ADMIN or
CAP_DAC_READ_SEARCH can then reopen that handle into a fresh unsealed file.

[Severity: Low]
Does fanotify_find_path() in fs/notify/fanotify/fanotify_user.c also need an
F_OFD_SEAL_REOPEN check when filename is NULL?

In the filename =3D=3D NULL branch, fanotify_find_path() copies fd_file(f)-=
>f_path
directly, bypassing user_path_at() which rejects /proc/self/fd/N with -EPER=
M.
An unprivileged caller with a FAN_CLASS_NOTIF | FAN_REPORT_FID group can
therefore attach a FAN_MARK_INODE watch to a sealed descriptor and receive
its file handle on subsequent events, inconsistent with
name_to_handle_at(AT_EMPTY_PATH).

[ ... ]

> diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
> index b198cc729cbae..fc1c1dc049b65 100644
> --- a/fs/fuse/dev.c
> +++ b/fs/fuse/dev.c
[ ... ]
> @@ -2181,6 +2182,10 @@ static long fuse_dev_ioctl_clone(struct file *file=
, __u32 __user *argp)
>  	if (fd_file(f)->f_op !=3D file->f_op)
>  		return -EINVAL;
> =20
> +	/* The clone would be a second open file of the same connection. */
> +	if (file_sealed(fd_file(f), F_OFD_SEAL_REOPEN))
> +		return -EPERM;
> +
>  	fud =3D fuse_get_dev(fd_file(f));
>  	if (IS_ERR(fud))
>  		return PTR_ERR(fud);

[Severity: Medium]
Should SIOCKCMCLONE in net/kcm/kcmsock.c:kcm_ioctl() also check
file_sealed(sock->file, F_OFD_SEAL_REOPEN)?

Like FUSE_DEV_IOC_CLONE, kcm_clone() allocates a new unsealed struct file
attached to the same kcm_mux connection.  An unprivileged caller holding an
AF_KCM socket sealed with F_OFD_SEAL_REOPEN (without F_OFD_SEAL_IOCTL) can
call ioctl(fd, SIOCKCMCLONE, &info) to obtain an unsealed descriptor for the
same connection, bypassing F_OFD_SEAL_REOPEN and any other non-ioctl seals.

[ ... ]

> diff --git a/kernel/sys.c b/kernel/sys.c
> index b341910f24ee5..044ca24f20383 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c
[ ... ]
> @@ -1979,6 +1980,10 @@ static int prctl_set_mm_exe_file(struct mm_struct =
*mm, unsigned int fd)
>  	if (!S_ISREG(inode->i_mode) || path_noexec(&fd_file(exe)->f_path))
>  		return -EACCES;
> =20
> +	/* It could be opened again with /proc/pid/exe or PIDFD_GET_EXE. */
> +	if (file_sealed(fd_file(exe), F_OFD_SEAL_REOPEN))
> +		return -EPERM;
> +
>  	err =3D file_permission(fd_file(exe), MAY_EXEC);
>  	if (err)
>  		return err;

[Severity: Medium]
Can F_OFD_SEAL_REOPEN still be bypassed via /proc/pid/exe and PIDFD_GET_EXE
if the executable fd is sealed after (or concurrently with)
prctl_set_mm_exe_file()?

This check only runs at installation time, and replace_mm_exe_file() stores=
 a
reference to the same struct file in mm->exe_file.  If the caller installs =
an
unsealed fd into mm->exe_file and then adds F_OFD_SEAL_REOPEN (or races
F_OFD_ADD_SEALS before replace_mm_exe_file()), kernel/fork.c:get_task_exe_p=
ath()
still hands out exe_file->f_path without calling nd_lands_on_file(exe_file)=
 or
checking F_OFD_SEAL_REOPEN.

As a result, both /proc/<pid>/exe (proc_exe_link()) and
ioctl(pidfd, PIDFD_GET_EXE, 0) (pidfd_ioctl() -> task_path_open()) can still
reopen the sealed executable into fresh unsealed descriptors.  Checking
F_OFD_SEAL_REOPEN on mm->exe_file in get_task_exe_path() and PIDFD_GET_EXE
(or calling nd_lands_on_file() in proc_exe_link()) would close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D3
