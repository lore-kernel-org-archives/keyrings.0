Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538904;
	b=eQZ17rTNhFCgSx7mIPC83E+3LStRdUfgZnlCy637pXQBx/JNiW42SbHHcdVD3wST3Ey5
	 SnDlUoZKgdmSfiCbRjMmadydAgo6mdigNNYGQPaAYFurDP4ozFFOyAn6YAacx4DOpo/m0
	 1TZTIauItKDUlO1ozyvmJdfuCr1Z3yv0Tqnf/bkm+HD2iTr8fQELzmmQnxYs7KqZ572FE
	 qjyKKVEE/TLgyBUsROJ/fM9YYMjSuMV81kSxyGyBpKcReI5mTonPLXbExIWAuu4TpNTjW
	 j6pwjqILfICc7Jsrty9FMOoC5jh4Fkrdq24pfNZY306D3dEdclgaADMCAINor9A5I8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mn5K6ewkMUPYLqDkbVLp/5owWpQ7FfGjVSdv0Myyhs=;
	b=ARmSD6jaBewaD8NtVJG7UEu+soH1W8c8SMiIAnl94a/n0cB+1tIJWXEUU8HEwpsY7o39
	 lvDqrbTWU6KNAj2WwXO1l+X6XUJ/1Q2LZBoNRJDZ3rOA8EwE7CjMt58L+/g3lcs5MSSiP
	 3SLV6A0PcHD7y4vcx+WPzPVY6m5EHK+g4FlWP2bzddwMPpUtlBDBu6VudOFQ9ZYa2kALb
	 liIIxXejdMFF8MIdzLVMrbxH7AyUp02AUvWxLe15l1Q8p2XeUenpkzvIo0BqzFfln0K/o
	 yFlZoWXu2m1RY+Ak8ZuoxNAIgN/xyRMZD7D/LF2HqQtLYpvP2alpzXXJVcvy9Tg+o4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adeS6bvE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE12606A31D;
	Thu, 17 Dec 2026 20:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adeS6bvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7DB1F000D9;
	Thu, 17 Dec 2026 20:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538903;
	bh=/mn5K6ewkMUPYLqDkbVLp/5owWpQ7FfGjVSdv0Myyhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=adeS6bvEDRJJ0dlSjXOa/eWrshEhT453lDFBbFOJz60G1fqSBZchrvVqkydyltPFV
	 2gclB1s7H/ZO1OwKPRDqlB87oLehideKC/GymSdvvbM880YK+C/y697sU4Bbsg7YMk
	 nryRLSIo1rKh2X9PcDsxjopN6aDdMIVAcTwRTEctd3k5jPvW3p0iNvd9BTsxhJSLbV
	 GAVD7fd7F4S5rzlMFXFltLKFAu7yJJIyMg2um6AQLMadOY82+jG243i5OTLg38gyy5
	 DM45i0ZO1D/TOvnjEoDmwulpjA/wDbjeAGLacMW9AS1CtgR96rLTS2LjnweIQrHhEi
	 SNcrrMtkqS8ig==
Message-ID: <sashiko-outbox-276161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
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
In-Reply-To: <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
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
Date: Thu, 17 Dec 2026 20:21:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cred: copy_creds() mixes guard(preempt)() with goto-based error
  handling
--

commit 77a282898b14c026058237abd1fca9bc6da96422
Author: Josef Bacik <josef@bacik.io>

cred: add a cookie for the process

This commit adds a per-process process_cookie field to struct cred,
assigning a fresh cookie in copy_creds() on non-thread forks and
preserving it across credential changes.

> diff --git a/kernel/cred.c b/kernel/cred.c
> index 5e10e0bdd11e9..90b676084befc 100644
> --- a/kernel/cred.c
> +++ b/kernel/cred.c

[ ... ]

> @@ -316,6 +319,11 @@ int copy_creds(struct task_struct *p, u64 clone_flag=
s)
>  	}
>  #endif
> =20
> +	if (!(clone_flags & CLONE_THREAD)) {
> +		guard(preempt)();
> +		new->process_cookie =3D gen_cookie_next(&process_cookie);
> +	}

[Severity: Low]
This isn't a bug, but copy_creds() still uses goto error_put for error
handling, so guard(preempt)() mixes scope-based cleanup helpers with goto
unwinding in the same function.  Using explicit preempt_disable() and
preempt_enable() around gen_cookie_next() would keep the function
consistent with its existing cleanup style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D1
