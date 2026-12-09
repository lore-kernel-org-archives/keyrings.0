Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857489;
	b=hjzP0G/uoN31fxtf+3dikulA3OI0OXDzCcea3Io1JhXx8eew8/k8pOFRU5uwEV382I1X
	 XxKd8+5Y/2Ahp3KmoDMhJw30KxmDwDBI7/RGUijRvHOiaxlaF9dTGUb5Oo1jDkbso4+47
	 kqjkkDiXTJCa2qf+mg00kELUcvVtVIz81Bmp3QOTfRKL/OnwjTRAlspc1J5T3ScTAQ5Dc
	 t9S9h7rpWzO0D9rZ1yToaor6qN2B7ebZZhIcETWDzGsRnyo5BsBqRSSPMk5muLIvY2MYf
	 hrcrKqhKiL81Hle4tx/xXRrbDxV59nHtAp8XII3s66YK6g9GPBFoa1i8RBkUYW4OpVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K3Nc07o/XtJ16+SXwUbEQFsR2NxATXJnusbJNP5jp/I=;
	b=mBv0qcFb7tH8FEiWr8hIW7PUS8616zP9Nt/FAPlNrJzopYkky9xMow7cbmJfussQ6CO1
	 m6u7aIqHB4rTbIEie3be5npjL7c05Hvk/SMk2QUV1jS888LBwfncjfTLmiJn/nri1pAvm
	 asXg8cm2LRANt4leie3O1JyTrxX+zfjCn7sbHq+i4T1uBNg54PJv/b5ko88FQMa19ebf8
	 cp+tI0imdVsOOLmHn/cQZGjpLVgnfIuYDJPiKB52YLLNCx9wU/67TBGIs2FULQVF/ncPb
	 K/jnFuq5EHnOpTGRj6fWMj9v+vwpwScA3zB2IUEwRDIzvPjaMYjraM3GQdO3Kcva07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTgbzy4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1AD7E606A31A;
	Wed,  9 Dec 2026 23:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTgbzy4K
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0BC841F0092B;
	Wed,  9 Dec 2026 23:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857488;
	bh=K3Nc07o/XtJ16+SXwUbEQFsR2NxATXJnusbJNP5jp/I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aTgbzy4KkvzXWRDkRdEx4HhE1DtpjPt3Njml2+BC65unsaIttqyfrwI7eCpwIYa/K
	 2XZfe1c4we6XJBcwBOv7koKuVNBmm7FGJ9vmqrLOQ7j4qRtuvZTZ3qPTPja4+Q2NWd
	 PdTBAR2zpapOJiOC9+rakXDkb2IoiqU49W1ha5n7ShHWiW+1/8i3DY0z6QMzThhHwJ
	 zsgfi6dWpZ/Vs/Rv+3eYbN6eJwZYO1O+y8zM+bHNjYWgfrBdbaWVf7yfq8CSprte0h
	 Ycqpv+GcEVBA7EMKQiK1robt8CgbSxjPTDzev2dRxRVdoIyG3716ve7rA9MQG+yGtv
	 BnlaGREIkgFXQ==
Date: Thu, 10 Dec 2026 01:04:45 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] KEYS: Check for keyring cycles through restrictions
Message-ID: <axnejYEZ2ZMsvLvf@kernel.org>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
 <bb2b38c4-08a1-4d4c-b1d5-ae14127caf09@mid.andrii.net>
 <axnd-7O8sPSLR3VG@kernel.org>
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
In-Reply-To: <axnd-7O8sPSLR3VG@kernel.org>

On Thu, Dec 10, 2026 at 01:02:23AM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 09, 2026 at 02:46:53PM -0800, Andrii Tereshchenko wrote:
> > A restriction that names a keyring holds a reference on it, just as a
> > link does. keyring_detect_cycle() follows links only and
> > keyring_detect_restriction_cycle() follows restrictions only, so a
> > cycle made of one of each passes both: restrict keyring A by keyring B
> > and link A into B, in either order. Once nothing else refers to them, A
> > and B hold each other and are never freed, and their owner stays
> > charged for them.
> > 
> > Make the cycle detector walk the keyring that a restriction names as
> > one more child of the restricted keyring, within the same depth limit,
> > and use it for the restriction check too: a keyring must not be
> > reachable, through links or restrictions, from the keyring that its
> > restriction would hold. keyring_restrict() now takes
> > keyring_serialise_link_lock, so that a link and a restriction cannot
> > pass each other's check.
> > 
> > Restricting a keyring by one that already links it, such as the session
> > keyring it sits in, now fails with -EDEADLK, and a chain of links and
> > restrictions deeper than the search depth with -ELOOP.
> > 
> > Fixes: 6563c91fd645 ("KEYS: Add KEYCTL_RESTRICT_KEYRING")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
> 
> Please at least write your own commit messages.
> 
> Applies to all three patches that you sent. You make zero effort
> rationalizing your code changes, and this is a problem regardless
> there is a bug or not.
> 
> Br, Jarkko

Thus, NACK for all three. Please, address this properly and make
sure that YOU understand what you are submitting regardless
of whether or not are correct as code changes.

Br, Jarkko
