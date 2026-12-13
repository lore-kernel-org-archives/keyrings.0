Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185864;
	b=ZDb9o3UM3ZAL0OP6zTtxmjXOZVvaJ313jTkNdIyFIZNAOqjz8skJe7o64dhUkTqrE4E1
	 9CqYCGU/dXDpYxlg/+dIO9AbpLJPjvob2Ar/1q/3ySkNLDLfTClBqw7UEZ+ATV5jjbxtI
	 p0X9U6uernH9S7fT178eSto2+gG0QYgfP3oEBpgOiTgsecQjOd9pCio8NmKCFV6F4FyN/
	 dIm+k5ysiBjSXpLwK3FgrNfbNtdGz4HDTEliLWYvV46As6hKduiahe3FZn1whHOzppHTu
	 nNyu9jpTkwNPSmgqUsV2bsI1EGvJx5F80V7Z2GDaCfRTFOO8B+gShUb1PDH5O0XcWAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185864;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Dbh5/BgDLHJAF10f+5zOOYzhjQ/b2kqKmAlvSEqsAyE=;
	b=w/RJYJdzZ5MvvPccdP17x6j4jA3qFggiNSI4IctIopGn3nkEAwVJJ37bZgYk3ayiuBgy
	 BrpKcvutjOVnVo5+ozfXN0gwZ+Y3w+etU4mY8cU6lhzxSUNysYeAd2bfC7m6+7gUHombO
	 Gdg3UHqSkyCun2rx2qc35QxUERLINIZxQ0xfHrVqVi7Ao14NnU0dPef5SNCNdyjMBPEsy
	 XVSrtSG+eTZ8lHXIRwYPViBybnzqg5qmxitOH0OpZntyCy5v9GoBUDo4rtknBFIzKZOZh
	 jKS9Cyq6uERZewQTmx4b7Be4eGyEgnCdJLcMp4XCX5utpj/Ru9qmsaJNHmEsIpiXUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMpSuh6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4840C606A31D;
	Sun, 13 Dec 2026 18:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMpSuh6l
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 834631F00936;
	Sun, 13 Dec 2026 18:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185864;
	bh=Dbh5/BgDLHJAF10f+5zOOYzhjQ/b2kqKmAlvSEqsAyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nMpSuh6lC3+hnpu8c28JE/pCysLgOxIruGZEsrhI5zM5BwT89Ldb9WDKO54hRRwwY
	 5dMmhlh1jpMRLobTIMNIh47Rbd6mEA7ZdE7XX6pxQVQq30Wns2opx5EIc6HKTPLRTr
	 0tvhtwfCukJGLSfOfHpGwpvXo13A6hPLOIxjaTfY3eB/l1FirxeSxeSnorZdoAIGUL
	 mOq0igOQHqJYA+WYqrjErpyIodrNWqYlWbgF5L7y48nb9Hu6zowFRywiFjs5Xb4pjE
	 010iG4v10tNDptAgLOHOajBuTjY2YOZYF52ZE9am/1KagoquU3DOW2UjS9ykIBjEkw
	 hYzs1woS2XRSA==
Date: Sun, 13 Dec 2026 20:15:32 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-integrity@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: Re: [PATCH] tpm: Use a static template in tpm2_create_primary()
Message-ID: <ax7gxHmWo4ywD7I6@kernel.org>
References: <20261213044830.545541-1-jarkko@kernel.org>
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
In-Reply-To: <20261213044830.545541-1-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 06:48:30AM +0200, Jarkko Sakkinen wrote:
> +	static const struct {
> +		__be16 size;
> +		__be16 type;
> +		__be16 name_alg;
> +		__be32 object_attributes;
> +		__be16 auth_policy_size;
> +		__be16 symmetric_alg;
> +		__be16 key_bits;
> +		__be16 mode;
> +		__be16 scheme;
> +		__be16 curve_id;
> +		__be16 kdf;

I checked these from my tpm2-protocol Rust crate, which I use mostly as
my TCG reference (it has the full spec scope):

	#[derive(Debug, PartialEq, Eq, Clone, Default)]
	pub struct TpmtPublic {
	    pub object_type: TpmAlgId,
	    pub name_alg: TpmAlgId,
	    pub object_attributes: TpmaObject,
	    pub auth_policy: Tpm2bDigest,
	    pub parameters: TpmuPublicParms,
	    pub unique: TpmuPublicId,
	}

	tpm_struct! {
	    #[derive(Debug, PartialEq, Eq, Clone, Copy, Default)]
	    wire: TpmsEccParmsWire,
	    pub struct TpmsEccParms {
		pub symmetric: TpmtSymDefObject,
		pub scheme: TpmtEccScheme,
		pub curve_id: TpmEccCurve,
		pub kdf: TpmtKdfScheme,
	    }
	}

In the Rust crate they are with names as they are in the TCG spec except
changing to snake case. I noticed that I could fixup a few names in the
above according to this.

Br, Jarkko
