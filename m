Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017345;
	b=J1qYy0UeseCERm6CsGeGPrWuYQCN3ZqFggAjqeA1EmRMMFGjlyZaowxgJgylYW/q36KB
	 pZKFVWqRz+e+ll1PsSxG+z7tpTyiXluHo8WP9Yoo4rl9myj5tHVS4863R8QCZeCuhgNhk
	 KLRf9OSxdVv9LjXTjkL+JkQZ5uhafRA34ZFCe6WWBBjAvlLr3//XoNRp26H72cyG/IJQ5
	 WGfTQWEsatPqsB8mLwvU+2TIV+V00nylMh4gL6ghfW5xg8LWnuxGTY6Vu9W7nvyIIlCEU
	 zDB5hIEFjcfO32LV5kxURIFIU65i/czyWFrwetIbcQDebMuzlX7GYk3HKc7WH6XVOhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
	b=MxVOHatDk3Kjb6q04YS9aW7cC0PzBM7BE+YAEzEAhWopU2y4ze2yuZ0QQYf+k2RrSaBh
	 +n+ImhtBqTefjngfW3+vOs7kaxB/+t4q9B+qA/5oT36c+wMW57Hk5XEfkRV/wH0ysBI4V
	 SsnUDEF/asDY60xjF8hEbtiXp8p3KN0F/p/wusrg35ip+0pPZS8BEc+BuxKzyu3JkpJ0I
	 H88HkIB7PNWKHMWDHtjiHvZVuUFwgc9W6EItRut6paowFkiESuk2rJANhM8FzjuzYAoBT
	 3YJ+VcFUYQWDYWWEvDfwC3QzzXF56xPmXB+PSsAnpZ/RLvjEFy7fvK68uANMPy+jPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="V/vjHb8M";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB874606A331
	for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB874606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=V/vjHb8M
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a440c3a02so125590185a.2
        for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 11:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797017338; x=1797622138; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=V/vjHb8Mfj8klL5xJ09R8ACbkC2VieqgQWqUMzQuGqyjknJgTnnTyiPjBVm/U7OU90
         GeU7m3VPd7SBUiWVGv5bn5lLXCvJqweHkOVK+hMdfwoV3FiZT3fCzyrXPu6pnByUfbbm
         RdGMv2tD5NElPf5qOycP8FhEAKfGRDC+WOopo62oR65fFOG2hib6BJ6cFILytvrWHJGh
         ZO4ojRb2A18Y2T0yMBBKS4vNezc2Cu0ELoWoNZXWtl3GGFOyVRvMT+DZzsz0szHOSwDX
         VKo48hr0pVd7+Rr8OC1Cwn1boHJmlfoPTP5dn+2rXPq/HOEQgkkSQhng/kTVr/7TH3EV
         omwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017338; x=1797622138;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=yN1mmA39sr1DyzZbYGJAv7Vyq3g/0vzgi6niOdTXAdGhbPrfU0Cos3rbYGuZlgSAgx
         adGKpy54pVUu7HbXiJ/TxAB9kIxmFD3crqcKZhCsj0+LiA9TJGX02in2lfSgj8vLSmDS
         ZV12kGy1h3m7ieABfoQ3T8pGUtsH9RTVcaJ8oDzdGYbRRLZgA0yVzcWpMPJPV8KMPI+3
         LlXboi6bsygD4hU5ipCzaEX1cOsjEEhseevwG+QzfJlWhXVR+82W6JdphfIa+TgD70M7
         ON+PLSUlVVJySKU08T3vjXnatnIXKg76yfKAKDOWdRkTVpXW4X3z8vAPD6wHGRPfiUsu
         wgfQ==
X-Forwarded-Encrypted: i=1; AL+hErEAaGV5HCJW1i/JNZ4bB7bFRdFmW1OX0UFJe71VsdT5vWvN/87izMPL4u80pe+tL2/l5FKD7DHNwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z92ODlL4CHQ2uFT2jU+7HyuhFF5A0CB8QTNnuo0xefaIBn5P4xq
	NpQtuBPvg55Ygyc49J0bLtgdl9biWkE0IHgCGCgM62yuuuRdAVf6z5HPeBrBCRFM0bc=
X-Gm-Gg: AZFdTZergiE+vROo46xIW99JWLZDcCuKdhkbJX00eDH4XZCgaiW21DYbjzk7eLfPYll
	8CrRQjGFm208m5dQrBqrf334IeY2DfvoYNCUR+GSFfW7GFtJ3YIktXH4GYD9iEliGR2pv7oxt2u
	op5ryoMHCP6lwausdJBanJn0Q+ss/RYJCM2Jgv7Id1F+bofOfqvxo4pstlcakXt/kSyHnK2dfgF
	r0UJyCoXh7YUtnuunFpB3Qr0169leryflFWMadWaqKnLQT0z7cX+qGUv77kToaZnzkvl6vWkUBY
	K5fHHj42JdWO7dD2ciVsgtW/8VpeomI2nX50QRUv3hevqZSa1sXg2HMx/D5daXX2KrC4BpXQ0m1
	ZCQf3yDM8S6pSZ2G5ZE8nOj1n+GOY1YfeoMrM9aqyqOP87B8tjyNLo7SWRbOnUedxl2kLPYGJpk
	5rnX63p5JqN1xF7DAxDw9+tudzXyqXZ0XnEMWqqUZrouYOIeh1L2TUJCrMezomHpnSfbr8/nTek
	2Xd+8kCqpg0OwjpvSuKrfMuAoip19977bBtLa/zhtofBU56W08du8k72G6vmsoiLWn774c/PfuF
	bAMnnjBZWTZZmAztiZKvNpKoHgrl9pY5duE4vJIKHvWF2hlrMiqhhGk4vgdZZRAD2/ue4qmvmwQ
	5iKJb9eB+uWssYMu+p3hXPmofisfx1fo=
X-Received: by 2002:a05:620a:462c:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ae6db32camr577894285a.54.1797017338533;
        Fri, 11 Dec 2026 11:28:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae48bdafcsm309587885a.0.2026.12.11.11.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6Ia-0000000DT5S-3kcI;
	Fri, 11 Dec 2026 15:28:56 -0400
Date: Fri, 11 Dec 2026 15:28:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Message-ID: <20261211192856.GG2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> [...]
> > > Note also that all the HMAC values are computed over short
> > > messages. Re-expressing those as one-shot operations rather than
> > > incremental ones would make that a bit easier and slightly more
> > > efficient as well.
> > 
> > So basically allocate a fixed message buffer of max size and copy
> > into it before doing a one shot HMAC over it and freeing?  Yes, we
> > can do that because our longest HMAC sequence is roughly 4x the hash
> > size (so a 256 byte buffer for sha512).
> 
> There turned out to be no efficiency gain with this, and we compute
> hashes over the entire command body anyway, so it's easier to verify as
> a drop in replacement if the current form is kept without allocating
> and cleaning up a consolidated buffer.  The way it works is that a new
> tpm_hash.h is doing the switches and with a constant hash and code unit
> proximity, the compiler seems to do a good optimization job at reducing
> unnecessary conditional branching.  This could all be moved into lib,
> but keeping it in tpm allows us to use the TPM algorithm number as the
> switch rather than having to flip back and forward between crypto and
> TPM algorithm numbers.

There a couple places coming that need to use the TCG defined hash
numbers for hashing, it would be nice if there was some way to not
have it tied to tpm2??

Jason
