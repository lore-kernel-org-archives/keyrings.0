Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693433;
	b=pc2BNB6RqicV7tHEQtyzvWnfxlwV/PXFqpgq8BuylCrT7JOFMzko+XTeYlYeUesXquxr
	 +ESJq7xGfX+Qn6I2wtKdDjAZLvs0ENRNqXraVr+zh8XiRxZU39WvK2DtilSTLVrma2yC8
	 /c9Nb6Bgej/H9bWtJbrwo8YSU4GLx2Q7LbT3ABZJ0EUOEOirXrgM5nvdFeUrSoNv8rbEY
	 Hj/DKIM99GJ9tVQ8AccRekiVrFc93Eov5gWpZqK6NZITyV18BaEfgdpRgsguI6PNgNOno
	 572GEB+oqWykGMWwpomGb/dNcXU0GX8kOmmaMsLgd+TuZkiwVCQyZYtuNCsqOEL7Cfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4GzrgQwW5U5++ZYp5+sIODSX9ZuDMg/SClP5Thkzzhg=;
	b=tnvjYCK4XRS4BkvraGPxbMJ2zsCtStXs12vFBho74Jqd1al1xRWRM64CSaRDswm6fiWB
	 o50zHssgfNS+z5JulKu756QxWQyBOgN553jzcXpEJWg+X37P4ccADSyfAfPJOePqX4W2N
	 /phD53u/B7gkVAMr8Nh5TXi4hsdfi+v5zx1CAvtd+GT/a/D5ps5BmZZult6gLCcWTxUhj
	 Opmgku9XxAVbzE/HNuIlTsmfqI6PqatwWuXXirR5NTAJ037NpYgF8I7t2VHZuJhmjoXrh
	 WCUaHNfIRY/He9GhHpujQIFwh/+8DlXywuPvwX2dsa3NstUzWmJHxju12f+Bajyw5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYJld7uv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D02606A32F;
	Sat, 19 Dec 2026 15:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYJld7uv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4115B1F000DA;
	Sat, 19 Dec 2026 15:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693432;
	bh=4GzrgQwW5U5++ZYp5+sIODSX9ZuDMg/SClP5Thkzzhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BYJld7uv71Gf4FmR75vjmszdZSkEwDnJgwr59qj7+3P1MIIVP3axPnkg4Jpx97lMr
	 D8AqqBPKb2ilbwe1quLES79oyHFLIb+YdOM0Zg2VS32Dj1FXi7okl9bOcOxuorhSKP
	 718Jja+sc/Xj0xW/mQOOlRT1Cl/wlzfS29l6RRIg260VLFduNF+UW9r6tiFau4hwll
	 zmyZiidDF/s+ejIUczU5SmfueIS56CZBt9nXik7wCf+8TXHRiHiWScz2qkcDbusXbE
	 d1sDPLhHOVxIT9yASB5X70fGprO0QdiEAssEhNPnWbzott5hTyoNkcwgmI0mddvsuN
	 7HT5vX1X3+o0g==
Message-ID: <sashiko-outbox-279580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 05/15] fs: add F_OFD_SEAL_FLAGS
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
In-Reply-To: <20261218-b4-ofd-seals-v3-5-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-5-93593b025d9b@bacik.io>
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
Date: Sat, 19 Dec 2026 15:17:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coda: coda_open() ignores F_OFD_SEAL_FLAGS on
  host_file->f_flags
--

commit f00f8acf3f61869b188507d47a9e219eaa8b47e4
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_FLAGS

This commit adds F_OFD_SEAL_FLAGS to prevent modifying open file status fla=
gs
(except O_NONBLOCK) and file ownership on a sealed open file description.

> diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
> index 7729a876545d3..2c453340db11f 100644
> --- a/fs/autofs/autofs_i.h
> +++ b/fs/autofs/autofs_i.h

[ ... ]

> @@ -229,6 +230,9 @@ static inline int autofs_check_pipe(struct file *pipe)
>  		return -EINVAL;
>  	if (!S_ISFIFO(file_inode(pipe)->i_mode))
>  		return -EINVAL;
> +	/* autofs_set_packet_pipe_flags() turns on O_DIRECT */
> +	if (file_sealed(pipe, F_OFD_SEAL_FLAGS) && !(pipe->f_flags & O_DIRECT))
> +		return -EPERM;
>  	return 0;
>  }

[Severity: Medium]
Does coda_open() need a similar check for F_OFD_SEAL_FLAGS on host_file?

When the venus daemon replies to CODA_OPEN_BY_FD in coda_psdev_write(),
venus_open() passes the fget()-resolved host_file to coda_open(), which
unconditionally updates host_file->f_flags:

fs/coda/file.c:coda_open() {
	...
	host_file->f_flags |=3D coda_file->f_flags & (O_APPEND | O_SYNC);
	...
}

If venus supplies a flag-sealed file and a caller opens the Coda file
with O_APPEND or O_SYNC, coda_open() modifies host_file->f_flags despite
F_OFD_SEAL_FLAGS.  Rejecting a flag-sealed host_file with -EPERM (after
fput() and freeing cfi) when either flag would be turned on would match
the autofs check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io?part=3D5
