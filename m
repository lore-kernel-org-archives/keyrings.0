Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938586;
	b=rtkVCdKXTQQf8zmyK+Cmesgt9/Zo5P8SrRnzfabYmnWURb7I31y2fFxhsbzquNSIe6ik
	 ubfyjj1LLKr3Bgb+v+yJYPXj8iJb/Dp7040GZhc7zXW6/Lv4/IavS9vCExAV+oy71zHH7
	 0CIp6J0ywL+/hBNOqkr33yI+t82G2PCKUGjPfseADgYQGwvK/hkE25C89p4PI3ZtlzHOb
	 t2K3l1F8LFZSmqkjDnpdy7CcTykbMQoHfmMPl+6/CJT5xypzq13Momm0ZBBtsmycvjGFY
	 2hc/UquTgrldtRpPF5+pCf80j8O+K1Y39js/LooyFydX5DTZj+2IHqx2j/xkkMiCbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938586;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uBCx+D2QRF24+tiWhVFpupCsNT4vdvjz1mvkevKlI+Y=;
	b=ca7kOsj9pSdJ80TbBpuFPdvpayTlA1FrgZ3GGM+wEiShGsBzZBwzGLJiA+h+NcmApnnA
	 0G/oBY869dm5PXWJzFGMLXXzB4Fgq+oj4EfipUrI4dBiksOpdZPnt8bjPjNqxbBJHw61V
	 ZTQkyT8NNp4iKiHTOWvVbOXeQiZofj3ebXnm6orZ3/PsrccOiKODg5mIKICHoqgVpjczp
	 IDvqm6hUV0c5bgK3uw2cwHA5K3zqBYNaFuL51mYfNhgYjPhU5uMFxNA0D/ZyxkS7zRrFw
	 2YeK5emJ/iiEvAY4g15qjFgKBGDrW+Ops20nSHunJeW5vPmKU4xQ/nOBiHlyDKfEDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxFMWvcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1C163606A31A;
	Thu, 10 Dec 2026 21:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxFMWvcY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 15E271F0092B;
	Thu, 10 Dec 2026 21:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938585;
	bh=uBCx+D2QRF24+tiWhVFpupCsNT4vdvjz1mvkevKlI+Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fxFMWvcYLC/7Dv5C944hlEo97gvqDWUZ461HDqGeU7LLFm0v39i8pRIssWTsax8i/
	 A5CWVgPBxjMnM3wUyyi0IiReKDcbUUPa14k3VW1OihOKLvaw8WV2qhBS2b8f98hm3a
	 9m/Sb2OQwqSF2XGrUkrCDguUEDJuPgTCPgrC63NEvm3cq+A62MS8B9gEENch/AdkD+
	 Qx4sIieho6vxYFHp++Epb04dNF94J7NtRX5pSJlgAJSBEEzq9pD0C7mvkkGYL+xAYw
	 qnt4/U072/qEJNhhl6t9wVBfBzrGRG4f2GNbQXUpsZdM+N6BCZFmTQZlUwAu9n/lrm
	 Q7Mgw+i774bQg==
Date: Thu, 10 Dec 2026 23:36:22 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] KEYS: Refund link quota in keyring_gc()
Message-ID: <axsbVrmWcRZN-JmJ@kernel.org>
References: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>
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
In-Reply-To: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>

On Thu, Dec 10, 2026 at 01:21:59PM -0800, Andrii Tereshchenko wrote:
> keyring_gc() drops links to dead keys without giving back the
> KEYQUOTA_LINK_BYTES each one is charged, so the keyring's owner can run
> out of key quota even on an empty keyring with no links. The charge
> stays with the owner also when another user made the links, so a user
> allowed to link or write to someone else's keyring impacts that user's
> key quota even when no links exist anymore. Recharge the keyring for
> the links that assoc_array_gc() leaves.
> 
> Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>

This sounds legit. I'll check this through once I bandwidth but only
now I can say that because the commit message alone is enough to
makes me confirmed that it is a good use of time.

Even in the case if the conclusions were wrong, it is a good use of
time.

> ---
> Found with a custom-written formal model of the keyring code;
> reproduced on unmodified mainline, without kernel changes.
> Tested on e844957d87c0 (KASAN, panic_on_warn=1, and lockdep): without
> the patch, fewer than 5000 key adds and invalidations, by the keyring's
> owner or by a user allowed to link it, use up the owner's entire
> default quota of 20000 bytes while the keyring stays empty; with it,
> no quota is lost (two boots each; the owner's case also on v7.3.8 and
> v6.12.121; reproducer on request).

I say this politely: I don't need this information. The commit message
must close the case, regardless of tools be it text editor, LLM or
formal analysis tools. Now it serves it purpose, and you erased
the need for this disclaimer.

E.g., the only AI opinion I've ever had is that it is yet another
text editor that changes nothing. Bad output is bad output as
far as I'm concerned whether or not fingers or bots did it.

I was always against "Assisted-by" tag because it stresses
contributors in a wrong way, and makes to focus on matters
having nothing to do with quality.

Br, Jarkko 
