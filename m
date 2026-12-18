Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629841;
	b=QsTwzMV5GEBQlkBG+jtFL41+mKLfGNzPQ9BIpKXTqdPxfN7iGAzSBw/yX2TzSPL1knKq
	 ADH3MukIiL3bSXAwJ/l5G+AshuOydJwYPFiJ2ivLpEeRaiPVqFgDO85IvAFb+mzFPw9V5
	 H5oohFHv5s/dBx+mE48YIEVPqd0aTFGGPQHFI3cumEeIVc3fzQlm4yonw3K5OUOpF+EqL
	 XIplmzNt/Hd9X+6VEd9DjZfe5sDDWqQjt5IzuPwjpoAuscPAwDyBCP0tMHP+i8vKJyJqX
	 pxODRrQ+d/n403z2e0DfIzb/OYoyw7PUpbM3JJH0j+MGiDa8YKiyU1UbQMzCx8botZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629841;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h2rfpdmQZLL07Pp6a2zE5yT63U6Np5RI6PMwQRK6ILg=;
	b=uLxY6l9HAYOWMWgg1aXJ56OxIfppdvkmXIEXct0rrFqB9Sa8fpA3AXTGh+D9h5WjxBE1
	 AzlN6C3ktbxKypDxr99wk8HTZXC2xwEzNq+EMfOXPEo55Tpx4oUzRzkYmxVhpSC8BL3+Z
	 W49YK7c+1VCNst9wd9VsfHEkphKVfvCZNVnT+QlNTgBoRXvlBp3Gb6M74kxjcwUIJCaJN
	 2qUWTwTcRT7X9mayH2DYEJMbx8Wva5BKr+YgTz+gJiex3kO1xvN63FcUD+N8pF/aUwIqr
	 SZvGPr4nfTt3lAyTEFBI1FcTTBns6w2HHcGs+DO/nPFJ8qEmGShnQvghlL7yrc4ndfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Btb7bYEB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SzX8p4gv;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6735B606A32F
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 21:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6735B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Btb7bYEB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SzX8p4gv
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailflow.phl.internal (Postfix) with ESMTP id B980A1380627
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 16:37:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Fri, 18 Dec 2026 16:37:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797629839; x=1797633439; bh=h2rfpdmQZL
	L07Pp6a2zE5yT63U6Np5RI6PMwQRK6ILg=; b=Btb7bYEBbrjV5i3BhtcQLm4Abe
	lZVWU2q0by1qC9Vx/Q9UERrePoaZ8/qERg+noe1+O74BsOzx/HNX5q/mCxAcYgqU
	+GOqd+hCslNawyRBo+wbJYITRpdM76A3sZRo4BjT6xvZWhbdw3JAwKpIN98PEhbq
	SLoAZrfN7AvmTm6+njYs8l2+c6L8VUhFKvvACb89WDm2z2qHQmZ2eCvqUNquaF+X
	qx8TdOpZ3LtpKBfGPZC5e5ET8yFc609vHk3B/zgF2+Iu/ClQ6CjYRtvvBm4CEkFo
	e/SU2eXi0LSTHgMeUsx41aWQxW/CF15R7IYBjv84duVQGcKc+Tf3eN5rcz9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797629839; x=1797633439; bh=h2rfpdmQZLL07Pp6a2zE5yT63U6Np5RI6PM
	wQRK6ILg=; b=SzX8p4gv+OH1Y92+as5ArcT5eCytU3GCpRRj4ACjErdcOkIkO6B
	EYDJYvJT2U6dbI7gztp/Wwm7abe0ZPrkFKWaW1n1qwUY71dJbIf5ps6g46YLI5YF
	px0hxVQsv2Pr/6owj8H6img0m8GbKEl2Xi+JhppVHZs5B+v9aKCfbEsUjOEMHxh5
	wR6c/E/4h0rxNM2RLO6367sifpPfqtNaAfHAC09j9ANQXvHG+4ZO0rZ9PokXTlbq
	Cz+q1SdpbUlExj17f96FB6CItaeJyqRi6f2r+nhANAzW6RVMUQ+QRuzjC6rNGuT5
	HSszY9AVMo3Goo1zDkL/4YhLFGkeqUahIfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797629839; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGtleXJpbmdzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:KdHQAeBgdhbrqDTQ2CdfO9/secvQCEh+jh1kI+ZLh/AiW1w
	OhqdDWP+wmYhCF9ANBJ9gr9S03dqxJw429li80XZga9o91awuVfAG+LSlXEBLXGy
	X89d0GnGP5k8nvoZaluNB0QSWZxQnA/R8IbO0Ke4L8vrnPzA9UNZxPUf8kq5oOi6
	qEwXGPhYSg4jjVrvNVNBqLcGSz4hSl9xIOOluobwhiyy+6dvFUy6YDs0R9VsabOs
	ZA1X9RlLRbeJVHQc/1IQ1R7PgQBl02sUDhD1qBqEmfFp/BCFVfBmrYY+etzjtbqm
	aFbHn0Hxsx22n7/gXewQnpvTQFKYHc44F+kJa4w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xXPcRKiLUfVQwY4pHWwSQJsF3LwUr9SMAZjSIvZ4K/Q=:8szDlNBQ9UpfwBF2Nbqpx6NkmmJ41a4KUh1gEzcIQpo=;
X-ME-Sender: <xms:jacla4oGNvtF7r8pk4S6IaP0i34EAgRqZljNr3mfl1-cY4ysW64XrQ>
    <xme:jaclawgtB5b8QVKZmhqsyYBLvL5N1rIrHccT_PBuzzHkRNBCFskWWAjbqnGeYPnH8
    _aK_snQ5GTDF8NQRh-RHShKKMcTMEIIxRHupXI__M1sYMWJVxgRUwv7>
X-ME-Received: <xmr:jaclax2Zo9FtI8FNeMMBt5Ty8EyF2VbGrSsTHApmvr19mh93llrw0JQCHYvG5rlX6PXodRuU>
X-ME-Proxy-Cause: dmFkZTEcJ8y9bOm1Vw5dz5wpuABwgKUcP2EV0T6jB204bOXzZDR+yiKrJfLLz7Ug/TsIW9
    lnyvCUOEEusWBqFGShvsG42EN1m5UIRMtoXQTVBBHG4hefoP3tdawgeladGue/PHfqVR2m
    0nN64x1Z1W1KSH9X0902kKFpS4ldYMlKdNCi+uPRloKloeRWgXzzs5tHYAocaD7Ch3BQYs
    UX8gIniJZ0kxXH/Qtqde9bc462Im7XElU5ZYIelEVnK/20sYi8OIllU/Qj8RKKRNUvZuDN
    pa+trPYWn/KYG6HWKaYQ31gpW3LpQ4po6a5MRgG26IZRgzZOgyOGbIKDGwYiGVKyeqPPSH
    PoFtVTErr1M0VWhZUwEm0MVaS8MAOKgvYueCrOOaVPLZUzxGakZOzaMJHqsOpz+duNfGLh
    3VnF1464fgJ4StVoKbTLP0mfFwCU+UlnyUOX60avEBUY0CN8HLpAtDeKx/0iNSxKe0PqfV
    oDhx9NTT3vAScfoGxYeBcLnyYNC4i/i6lz2YL0CDYVIUQguAgeB43YSSSQIB2dLJWGZZHL
    xgcRNrxK9B5oSVUXYTqhIUX3+XjitqCvgUHLrlT1VV38PbtDxtrSYB49KLFS8iSBqjK0w3
    9Wg8UUbtbxE7+rt1JpHLZEqJKDQQS/JhXd90gVJNU5qPipPZD7Ae/qZop4Cg
X-ME-Proxy: <xmx:jacla-aHXR7q_XlfFF4PJztSANlJyPVgPGKpnvUytm6P3QCB5PbQqg>
    <xmx:jqcla372f6O7INI23S9ni5cO97v9X28QW1HKSF97FqGF_hGKv2MtFQ>
    <xmx:jqcla8LIFXQavLUnPztYuLwl8BSeiIa42zrAotRtwkfGDXb_olWE1A>
    <xmx:jqcla6pb3YwHNlWZFNyoLKKGWGv0XM3Pf20pOrx4bQUNStUxAXZVCA>
    <xmx:j6cla-zcbC5OMMQ6I2hpeZTLpDH5t2xzReOgLR6J7_ONrdqFNxXYuQp1>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 16:37:16 -0500 (EST)
Date: Fri, 18 Dec 2026 16:37:15 -0500
From: Josef Bacik <josef@bacik.io>
To: Andy Lutomirski <luto@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Simon Horman <horms@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, linux-security-module@vger.kernel.org, 
	keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3 02/15] fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS
Message-ID: <1797610187.fa46ae7cf9fdc326@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
 <20261218-b4-ofd-seals-v3-2-93593b025d9b@bacik.io>
 <CALCETrWv6Pt4EODJnO8PRSwidDxEMKshE03svYTd0J-_CftRrA@mail.gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALCETrWv6Pt4EODJnO8PRSwidDxEMKshE03svYTd0J-_CftRrA@mail.gmail.com>

On Fri, Dec 18, 2026 at 08:02:31AM -0800, Andy Lutomirski wrote:
> > So fcntl() is only for those: sockets, character devices, and anonymous
> > files like an eventfd, which you can't open at all.  For all others it
> > fails with EOPNOTSUPP.
>
> Why are chardevs on this list?

Because of /dev/net/tun.  You have to do TUNSETIFF before you can seal
it, and if you open it again you get a different device.

> 1. Instead of the capability / cred check, require that there be only
> one reference to the file.

I didn't want that because it fails randomly, if somebody looks at
/proc/<pid>/fd or another thread forks.  However my bots told me that
memfd has the same issue and has this janky 150ms retry loop, so fuck
it, I'll do that too. Thanks,

Josef
