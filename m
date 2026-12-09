Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795838;
	b=3cPJrKCPyrw7Q1d4K7oEjsjdckCVm3eXnG8uXihwOsdvAWQoNu05fnonJwap7Lv/7Klv
	 25wcuFGuSp48nCd90s4sAiB6X8rM8jSRXdC1oEzoI4Rtk/pix342dEeTy4ltaHXHkPgMv
	 mbh/KXsfmn/2L7JYiW0GJoQLfpdaEhOHoCMPdlC2im1epQhhni0iYHSapfPoi1v5XsBlZ
	 0FoOxXliPaWoeHHJF/6hrfSp03oJ129hmWNcYFxP6AV+i/4THQTt2qu9smGoZyxmc4mcN
	 ORU31P8dF4M0kHYJFeYebLgMEfiHkTjR2T1fM+pMaIw+cbUDEQ4y9BrYVsejq1wUEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xQsetldAK15uAW138/51Pg3LqAKrf6dskzk3HdNE+cE=;
	b=eXhUuIIG0YlTeDFltg8RQfF3Dy6wlC/fPzpiJyYZRLaDVLHlJatZ7hhGJ567na0JYky3
	 mRD85WnqESIH0/3sqQo3VWR+V4/ZqU1vpn7Nm/ExgvT7s5IO/Y1shl5laXh3QLwXY4+Vz
	 2AIljCyg++kStHV/S3OVoDA36FXYrb7h8b+sNJpkrghPelfeoAmtXLZQvq0X7KsAhUFXW
	 lxyDGRg4T85j40K4gRI2Lwa9GGQtcqHhAvFRaVb6w7pGJ/P/CnmaKYMIHyRCX4NHwwJIr
	 ojfMgH2n2XWCqYW9R2173COG4UhmZl7Nvqcwm7BbNb0uF4LNNcGl4EEOWHPPS5+hNgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+vpPapT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78AB606A320;
	Wed,  9 Dec 2026 05:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+vpPapT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411141F0092B;
	Wed,  9 Dec 2026 05:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796795838;
	bh=xQsetldAK15uAW138/51Pg3LqAKrf6dskzk3HdNE+cE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B+vpPapTCMkpJpmRKY3X8SYFHU3Jecq0XkBNeguC1PfG7sR6JcOA0xVlD0ugPOYsl
	 UisZlBNyFIscCrKl+91x3V9qoZlG0lWiuRyzy7NaEJnXwJPTol8LQ9DSE3Stt+fRSf
	 0rKdEYxtza1NuDRiqxNaOwgGkQ2KFEkkG/whF8MDVqB/QzPM7O+MaBejz/OmFsaRc4
	 cLcikG0vPxLOkAhezYqnMW6zfl/TPaf8qS3dD2dOB4kuX/h+LWhkhUogdOgi3YYIbp
	 zM65aW9RUjGYiUlp0vpH0MFYuIrixsZXry9XibeMQ9xyVJzawivroBc76AuXEB+LNV
	 DbeEUIKf4SI6g==
Date: Tue, 8 Dec 2026 21:57:15 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>, Miguel Ojeda <ojeda@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <20261209055715.GG2380@sol>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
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
In-Reply-To: <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>

On Tue, Dec 08, 2026 at 09:54:26AM -0500, James Bottomley wrote:
> One of the benefits of looking at the history is that it shows the
> subtle regression that this series introduces: before this, a key could
> have any name algorithm the TPM allows; after this it must have a
> sha256 name algorithm or policy will fail.  The reason for this is that
> the hash algorithm for HMAC sessions doesn't depend on any property of
> the key, so it was fixed at sha256.  However, the hash algorithm for
> policy sessions has to match the name algorithm of the key for the
> policy to succeed.  The 2024 patch does this, but was based on the old
> shash forumulation which got replaced by the library based one by Eric
> Biggers.  However, the problem with the library implementation, as I
> noted at the time, is that it doesn't accept hash type as an input
> (hash is the function prefix), so, to fix this, you have to either to
> go back to shash for sessions or add the hash variable functions to
> lib.  I do have an updated patch that does the former, but I suspect
> the latter would be more acceptable to Eric.

drivers/char/tpm/tpm2-sessions.c has always used the SHA-256 library.

Originally it had an open-coded HMAC layer on top because the
crypto_shash HMAC implementation was too hard to use.  I made it use the
HMAC-SHA256 library instead.  That may be what you're referring to, but
at no point has it used crypto_shash.

If you really need to support multiple algorithms, it can be done
straightforwardly by adding some helper functions to tpm2-sessions.c
that switch on an enum to dispatch to the different functions.  Unless
you need a large number of algorithms (which you really shouldn't; you
should carefully choose what you are supporting) it still tends to be
simpler than using crypto_shash.

Note also that all the HMAC values are computed over short messages.
Re-expressing those as one-shot operations rather than incremental ones
would make that a bit easier and slightly more efficient as well.

- Eric
