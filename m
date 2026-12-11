Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021588;
	b=nBf75W6UcjVsYvDMdzAvM1YPVcpJe8aNiln1NP81jXz0Hg5lBjJFZ1R4HeEercWKLI3b
	 8CArzuZuy+RFV5fGz1dDvWwfCmvtCwyRGYJLvdOphFB9BJxlqIkEtDvufnN/1AsP+fl/M
	 z4GSnEeYA7DKFWNe9O6o5D17/fMyZ0heU/kFBvPXADlZMxGLJifJfevhMY/wjP0PdrwKc
	 L/YwIUnkcGNf2d9LzWnhl+tneBuXazthILHxuB3HmM7nnVqIegY5qpJF1ASuBzkkmzLmQ
	 FlrkhORy+l0ui2nhyD3+2Su6hVK/7xd5+Ed8d4HPrQcJV6hiNxgGVvy4vaUSEStU+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
	b=tUgk3bXCvfOXb2B0HkY8dYXGAQ6suexGVbJG0RLr/Re0lG91o/ldcRSCfWODF3t41deC
	 ejH7s43BhJk4Lq70y7kXESTCZzwG57n/QMpm3+wHbE4RrI0TMYDWyiPeIHqIUmtSe8SZH
	 i/5qodoDUF0/rz/jmldm+2GqPE1hWo1tmsSgl5S4+uBzLF8iR8ac/MSIh7e4nBLjAGYBB
	 1Bm9zG0n4WZlTDn3VVMeXIp6gaUpI50AaAhDADoRSAasl5YzXmTkdAX8mwkQa3bUWzchv
	 uY6ECX6aHLWBGOj//99gG16jSE9+om9MMEJLn+kFOCQEXC1JRjNG1ERN/isMMa05/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB053606A329
	for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 20:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB053606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495d543b91so90329085a.0
        for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 12:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021587; x=1797626387; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=TQT5jxgo1kaXOysGunUT3OWKEZZcaIKmaBjT+Y2y668Fx1sfZwkksR2cfMmx3mOeAc
         DnMFQjg1VueDO5T96fwO05hEXXPwDnHcr54q3Ov6YhMnV4UP9GDo5kmFKqqt0PvLsMgH
         52t1qPIEUKYXCkiyffa6CK6je5JeJ5isGH7tMRj7BZGsgtsxkO45yve8PWG9bQqV4jht
         iOXGQlFbVcZkBY2dWtHxu+TE8X5ouVHPE68KkQXKG8X6R1lPjBdFxryOvZJ0ILmDMkTd
         7KVKhSQ54TNQzSV7IBy6KYCfdAo7gEVkz9UA6MNbYj/E4dSh34IW6UYq2gmPPfTV/Bso
         C7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021587; x=1797626387;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=PKbSKtpbbJahlcz8bIOUDhsY1LY7d1SSPu+9bMLoBaFRANKy0VVRfWAYZDSwbkYLXV
         y6p/DFSuIX4vv+dyhcKAnUyiDwyMi3bZKNjzHpBjJL20g7o1EYCkvK6iGineCmt/V3rO
         71CEU2OcJj9DKxW5TDniScd4CpotEzZr+e8duWmT+LwnmEibFc6JKYdgoBHHAYvskEDv
         J19z+V+Kuvh5fOpzy78K2Y1xAmLUhJYBi6gJS+9LX+qMMzUt2GklvnHtNx7UA55his7a
         5eJzYtQnKP7XHeTJaL7z492+YI4lv59Kz/ItlIsV5RxPcYUXPDIFviL+L16Ui7Y3vkC/
         BaIQ==
X-Forwarded-Encrypted: i=1; AL+hErFy9PQKMiAYWfcC8gG+dEL1H1/mNhdqwxT3WMYVJ1iPfBYN3mnTh13WjBwItNqFbtompImZSIQt1Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DaxGR4G0HyenS9rWPneQdQOrjYGzmiILsWFvPAwmlNFtzi3Ey
	hSjtChIWMGUke/r8UFFRnAz+WM/oxQ/tiGspVcoF8rzFOzdPMHZSdq2UH1a9uudrCSU=
X-Gm-Gg: AZFdTZdy10bGimd0IICt4gvgHTj6qwbc6qwJMtZVhFCzbKy640LVYnNJrTtzanKiGZt
	V16D5tMNZ6ylb0pQT3x/IsenpuDuDPxGkFlT4zgaENyC+z/dPEapbX4mnOQROjf5BaNsdSiJvns
	oKZp9Pjbq5MRcFz1xVSjpwadapeZ0pJp4XHrKDu+yybyeGCcAa5BtGbfPhlclWyaJHBGHn4NMRW
	kedPcLpajT1A/jDutP7dzaIVzxFY7DWfnSlalvnXUZ2a/zJ6K5aeGA0/BFR7Xus9gDYC71fntFD
	7SJjWYR7FhWkdpRfIjZnOg3wzx3nVzg/FDke0MhfbTHtPZg+6Cra/BuQ715Pi8mKdy2FpWhJe+L
	nkxP1toH8ijRiKIZsytv7C41tTcmJbPHa5hZvhOZoaI8fh2CvJLuvIkh1OOHCX34NkuTvs4hssJ
	6Rtiqvs0SLHs/Jz0FaqExZxaR57XKFDAeWfeA4B/q5iKLCEEOUK/hW1LWSpejDM0Uqt6rMSAwQO
	HiDjLSfyDlNpGEfVFFHj/NdF4Z4p2bTlT4TMLPBd0iaRjEp0Bln1ltpE3e1OItDsF8YkYl5s9mk
	XK7gnHECxYvOKrsN2rLKiVD2HqU7yWZVq8xCiwUiF9vDhnIFQnyQlQ3Za8254CXalsU1D4sHFng
	yRLG+ROL5MqAyVqTh7opvEjHUizQbNKc=
X-Received: by 2002:a05:620a:3944:b0:93e:c12c:fbcd with SMTP id af79cd13be357-94ae6f6d55cmr635966685a.73.1797021586749;
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c86sm312307185a.19.2026.12.11.12.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7P7-0000000DcSF-2kdA;
	Fri, 11 Dec 2026 16:39:45 -0400
Date: Fri, 11 Dec 2026 16:39:45 -0400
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
Message-ID: <20261211203945.GL2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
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
In-Reply-To: <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:

> > > > There a couple places coming that need to use the TCG defined
> > > > hash numbers for hashing, it would be nice if there was some way
> > > > to not have it tied to tpm2??
> > > 
> > > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > > did you just want a more generic function prefix?  I mean it's
> > > doable, but the algorithms all have a TPM2_ prefix as well ...
> > 
> > I'm less fussed about the name, it would be nice if it wasn't in
> > tpm.ko..
> 
> It's not, if you look.  The actual hashes are entirely static inlines
> in the header file tpm_hash.h because it's used by both the tpm code
> and the trusted keys code.

Oh, okay, that works for me. Maybe call it tcg hashes since they
define the number space this is using and we can just ignore the poor
name of the enum for now?

Jason
