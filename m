Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080545;
	b=aszHV/wfRrYR7geSzLp+nqrxUhcL7VFFBEq9z9tVKWSt0oiKzG5WTrhBI5PgvUZBPYIV
	 wIhuB+rd3BpHb4Ef+hJFxsahn1A4yEzXPpK/w4SvGHMjX80ttXgoMb/oTp71JrlyqGAsA
	 KSLEmW6C9CUjWeR+FJcqi324JPv8xatx4qjTEuZ/Bmmsz7i+6rk+c0S+qwbPP6aH2jW05
	 tUf0W57iH0CeIP5t9H25u5qfT8790H8YWfXSqzWRmKlUoolIBaeTDJAVX4PB+Isi2Y6WM
	 2NzjNrD3Y6aN41xI+4ByeG2kI9dWl2F9mk5te75ocNmZiFHYA8/9Twf6GWPdvwomYcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
	b=st6r8ZIsM4yAZhIxmiu/TZ2YkmOKEpJ5vRHuyKqMARHuVvEqfxYI08J6nISRlzem/5Fr
	 l29R+m+pkXsImfLjY56V45B8psPQyZL+dHWO8eH7oCsKhb570j5qhnjusM9fa2HBhElS3
	 lRf7lJ1jTU9ez5Yf39uK42jJsibKuy36q491avgRLyvOSyepv1yw5HZLgsXQpt8fw3jTX
	 N3am4PhXYgkNjep0hHv0eSgmuvA+/m0SaUApY5/AZuxTVyUTI5OypNmSe8b+OesAVYir8
	 1HWe5WYkDqkQ0U7xsPKupDiUIh1Ic8pANKUkOaCOW2jGxeO0J8+qFVCkzOnjCjj7Z+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dnyXQTbv;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A055606A325
	for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A055606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dnyXQTbv
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f3c616c84so145660085a.1
        for <keyrings@vger.kernel.org>; Sat, 12 Dec 2026 05:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797080543; x=1797685343; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
        b=dnyXQTbvTNP0/LIvdDBEAH/B2uY6LYN/ROQ5zD5CmD1R7CDtGo439ULACzb3Hl/MQF
         J97kcunP35VQ7yYtEWU803eZ82uAhiZSLbBHpWPiXxrzB1ZLdBx3cjNCT4AtSOgS/+vN
         Km1Np9p5fjnVDsvRo2YYP/D4VQb1SGMjRut4O52llC3XPgJTb2RM73yK9tBHS7e5yP9U
         pq13YxMJGrHJg1d7f4UdO760YMEqd9lXbEZFXdas3fNbW3KgCSHZGDLZyVHyQ2o2VYy1
         geyS8qwc2BPKxFX/MPvvbDgEg3r4JHYwlX39jKJd3quNLLcfnUL4lS4+yp8KVe7e7UcR
         UCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080543; x=1797685343;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
        b=12gXowEWicP2hIGwUE8h+Y66XI//+VlHQ/xExPED1+tUaJ19ajGOuVEnn2q1qI0DNv
         kkMna5Ta6rTn+0dO2Fnw8lvn/AOLZorTaXAMKwDG1fuYkB0Pwd2k6gZ/X1ul8RkkJnFI
         gIGIyFQ9i/ZGiRuHB+s4A9ReN7EzWAONoaIVxN/Mzba0IzTXby5pGlKOejOZca8kxHNr
         AHN581veLbClCuc90S1DSsrkZFeXYugg7Mv+9FA6Bmq35l3KWZhEvD2ibfUfe12upbBn
         fK+y47222w9fbnxl6fqgnEXzJ0lBQKf/vIlprUmK4Rpm1RHc/Qlcxyxjdv8HplBT67dN
         Q8lQ==
X-Forwarded-Encrypted: i=1; AL+hErH8U2jznsPUqgBTu3/C783em68tbUHVqnTWMKvplmHe4wTBhPBz+fDZPEuiNL8E/UO7cip83MGb+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+yxClDe8SHApaqhbyslhR56CJyWYzdqgUCgudpMx0k6mxHPi6S
	k1ftXgcs39uKlj63N+m4AP4H4rBF79mICLjudBPIqqqiv/de3W5KqlXqbzxHSB/P/t0=
X-Gm-Gg: AZFdTZc/wtFgyVfTvRzICuGyUtdi1b+vn+uht5HiDkyxsEf/f23Zl+xHfQRNe22mk25
	/anUk5yV+Nm/vy5s8+vR5fi5jRftYAm7H5F5qIDt5rcbJMdMnXmA/kUtf7LEXeB6TRU/XwG/xMX
	G3pHIsmQ5lSN83Du1f7rcdqQ1nOE6Cyu/ywXeifgc/6wug5OZ0/Uh+fApuSbHCF3scQoBaRBIr4
	tEBerNr/lUwN+oMn22IyJ5ayAOcidpE6bCC1ezeR1MiPcVQqABmybCArEIN2MaUEprx1wkTymtY
	B5+ZyUGQ+rDIOdw8Lchf9XG5sy/KcqMXChb2Zhct4Su5eEXb7RUd5oi8LSD6ea/osGoHjTw62ui
	8BX6exO9wHr67r86FE9mHTz0ZCoL5VvkPdKT3ZA4gr7Fhb92BEWa2bYaQKqPtg+UqKFiz+FO9GS
	gGKQ8I2ziRYZtoZgUKdAjDt31uBY0WFlYEMRVaYJzULYXE+HARL//Toyf9+YfGxXrMYfpJdrJhG
	cjoxRiErf8vbTndEw7VGa5O8rLQNZNyroeVbXRLsAaxEtOt3yqTB2vfqyp1HssTrlQ3CHw2F/dj
	cLXM8fO/nZmEx3VNQkgk4LZpoikP2XyisJ0xau+2Q6T8wjZR1LUG4KO8FH4mzGMxSOoLhPOnLmi
	v0D+oVaHoQlnbj2HimuMFU96Zn+7a/5U=
X-Received: by 2002:a05:620a:3728:b0:949:7bb1:ac5d with SMTP id af79cd13be357-94afdea51efmr232965485a.38.1797080543244;
        Sat, 12 Dec 2026 05:02:23 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm457049585a.8.2026.12.12.05.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:02:22 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xcMk1-0000000FWrj-3IgS;
	Sat, 12 Dec 2026 09:02:21 -0400
Date: Sat, 12 Dec 2026 09:02:21 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <20261212130221.GM2497031@ziepe.ca>
References: <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
 <20261211203945.GL2497031@ziepe.ca>
 <axxgSiUbsQjiZsg5@kernel.org>
 <ae4d313f0c820ab0d283aa909a28f66285cdc7d9.camel@HansenPartnership.com>
 <axxuXNwx3hGX8I5k@kernel.org>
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
In-Reply-To: <axxuXNwx3hGX8I5k@kernel.org>

On Fri, Dec 11, 2026 at 11:42:52PM +0200, Jarkko Sakkinen wrote:
> > > > Oh, okay, that works for me. Maybe call it tcg hashes since they
> > > > define the number space this is using and we can just ignore the
> > > > poor name of the enum for now?
> > > 
> > > Just throw a proposal for the new enum name, and header that you
> > > think it ought to be located.
> > 
> > Part of the problem is the TCG is schizophrenic over this as well.
> > Their algorithm registry:
> > 
> > https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
> > 
> > does indeed have the values with a TCG_ instead of TPM_ prefix. 
> > However, their TPM library definitions
> > 
> > https://www.trustedcomputinggroup.org/resources/documents/tpm-library-specification
> > 
> > In Part 2 Tables 8 and 9 has a subset of the values with a TPM_ prefix
> > 
> > My general though is that because we implement the library spec for the
> > TPM, we should use the library style (TPM_ prefix) and for all things
> > that have a TPM_ prefix we should handle them with tpm2_ prefixed
> > functions.  We currently have no TCG_ prefixed defines in the kernel at
> > all, but if we actually picked any up we could revisit this at that
> > point.
> 
> Do we have *as of now* in the mainline anything using TCG algorithm
> constants that isn't TPM?

I hope my ARM drtm patches will be merged soon and they use
them. There will be more as we need to compute hash functions in drtm
land as well based on the TCG enum value.

Jason
