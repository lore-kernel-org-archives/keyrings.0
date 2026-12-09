Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826412;
	b=YvogfYyVV3mys6QzEu4W0Dz5wmUePObSA6fSUyhe2GjXq2Cfvjc5Mm5Lrlc18IDkXV37
	 PyYEbHGFCVLvY9UAj++uWQ9X/t6vJIuzt+EqcL0n32/21ssakaY6xUFXGV9ErOJ0fpupN
	 fVw0+nSN3/Od56glywPFT7DzDpVO+vQ8HeNn/tJXkQC1xYVGhG6bmT7IaZmBLTG03F1Io
	 AMHoqVDD5jlxr8KyQtrOxou0mzr4gZPcRluLF37UZLsQzRel19OrW4gPjkERZT0q8XSD3
	 V/4X7PQU4rL9AWjx5Nsf0QqCz/ZGvNkopFzU7xeIYYOvtidLd9wVBvt/3PZmQP0w5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ExKComYvJJH7jJ8Yfb1gOOdaAcpp7EqrTTjbz3p6Zdo=;
	b=IxHpsloXxAQP7Z+mNynPSDRCK37YsJh1DYiThP4+EF5wgVeT62uol98NX9DNNOE8vNN0
	 2Dg6wvU86FR5iWtpI2AoKzBAkAGPbXlQ1h3wBw99m8pkSkOw8eb9Bx7/8LvbHbeP53fpV
	 T0zkreC5EgHpkMDssCLuJH4OO2SoyRiAG5eCmrwMq9J/ZrZntdPigxMcxcWuEawMFYJ/3
	 jxJAFZe0fw0vBM9H/pvJplzYWEJXYli5+LbFTwiuktTPw6JxrFM1TNkbJD8IWkZBfbhk+
	 CQnQCClaYi0ziktr6nVXtAMREqs/zcTQ7C83lskZq6VLxW9pe/LQi4fBw0gXOZc8Jtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nKb151S/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D69CD606A31D;
	Wed,  9 Dec 2026 14:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKb151S/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2F8F71F0092B;
	Wed,  9 Dec 2026 14:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826412;
	bh=ExKComYvJJH7jJ8Yfb1gOOdaAcpp7EqrTTjbz3p6Zdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nKb151S//MFuJv/wkAHfc24sMFYEWGrWj/aEczhHZ+0oYJWF8z9aunf6t6s1KEDes
	 rjE85prP881k/kEF6uV99kkcpjVao+G4DMb0fIJkO21TOIwyCVFHuUARVzMQZcaBfq
	 JNZ9GLgBmzCmg7YvnNWIY1QTw2xahFF3XVxMm5Qm5sbhKK0ZHzarmid/W/i+tH72yy
	 3T6kAiaS73LU5s2Q37XcDGT/imRmbxwVl8O13yH8REZHxpnLCAhk6FYRkWAkhp+9Ha
	 AerH2iDbTovsx//1OVnHcyG5wMzAgF0YoT4NjiYMWmrfrcxem7SYU5TlmIOc3SjcFo
	 VxMvypM4FvHZQ==
Date: Wed, 9 Dec 2026 16:26:49 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Message-ID: <axllKaDsl5ZsktTk@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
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
In-Reply-To: <20261209055715.GG2380@sol>

On Tue, Dec 08, 2026 at 09:57:15PM -0800, Eric Biggers wrote:
> On Tue, Dec 08, 2026 at 09:54:26AM -0500, James Bottomley wrote:
> > One of the benefits of looking at the history is that it shows the
> > subtle regression that this series introduces: before this, a key could
> > have any name algorithm the TPM allows; after this it must have a
> > sha256 name algorithm or policy will fail.  The reason for this is that
> > the hash algorithm for HMAC sessions doesn't depend on any property of
> > the key, so it was fixed at sha256.  However, the hash algorithm for
> > policy sessions has to match the name algorithm of the key for the
> > policy to succeed.  The 2024 patch does this, but was based on the old
> > shash forumulation which got replaced by the library based one by Eric
> > Biggers.  However, the problem with the library implementation, as I
> > noted at the time, is that it doesn't accept hash type as an input
> > (hash is the function prefix), so, to fix this, you have to either to
> > go back to shash for sessions or add the hash variable functions to
> > lib.  I do have an updated patch that does the former, but I suspect
> > the latter would be more acceptable to Eric.
> 
> drivers/char/tpm/tpm2-sessions.c has always used the SHA-256 library.
> 
> Originally it had an open-coded HMAC layer on top because the
> crypto_shash HMAC implementation was too hard to use.  I made it use the
> HMAC-SHA256 library instead.  That may be what you're referring to, but
> at no point has it used crypto_shash.
> 
> If you really need to support multiple algorithms, it can be done
> straightforwardly by adding some helper functions to tpm2-sessions.c
> that switch on an enum to dispatch to the different functions.  Unless
> you need a large number of algorithms (which you really shouldn't; you
> should carefully choose what you are supporting) it still tends to be
> simpler than using crypto_shash.
> 
> Note also that all the HMAC values are computed over short messages.
> Re-expressing those as one-shot operations rather than incremental ones
> would make that a bit easier and slightly more efficient as well.

Note taken, thanks.


> 
> - Eric

Br, Jarkko
