Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432578;
	b=UAXdcDyXqKzhEWruIYuJuEc5YjL6EdVy5ngNJcoW87PenYGitCyt6jruvWtCEGR6soLY
	 nA+4XLXR8O3/xUPxkaQbZj/M/R9kZFXEQcrn0Js4TIspHri3O5ZEKWUORdIcq7LBbd4GW
	 RzoIRXJiSNZfOe+y/DgFT/OPExs8Rp1VtjeWvoN2lvXQcxgwC0+08zLmgzZSheyPb49zz
	 3MzOYz1CUTVgkb/70qzr6IBqtxN7/3VjvmDVShGZI7W2OUv0Sl2D2r2PeJ4wPph6lkQOU
	 UfJsUujTLrP9+9ExQ0GqzcbffqfYq/l10wr/onUeQOXxbkT+3A6JLhu4Cx1P0UK8Gyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
	b=WvtmaOuNO6S5VxRgOIVIkS+zKJpNcx5HeUe7iqYloPx+fVgeomr8kJ5EOoj7nJ8nwvU6
	 1gs7JdEytUCcthn7p0DrOtFT3YyxEtHDldmf4+mj0ZRVYtUUU+7/ho4P2ocLNT/8kZcMX
	 5itRY8QQMEhIo/zDmP3CZpUENOHyon7PEBNggRuGt6OVusQIRbXnOS2XUmJtS7mqsqmOC
	 KUJLiVo58lqhwjX1bIteu37AMBHEJZS8d7l2gcAiCjmiqZ6w7sTLsIZZQ0qOh0howF40x
	 KKG1YM7QogOykKOpS4TVBSG+0cuJ6Bx8NjHZcGlp0dZTa7zQcQvBlN0hdIemaOtIXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/62NxDX";
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED9606A320
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 14:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CED9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/62NxDX
Received: by mail-qk2-f9.google.com with SMTP id d75a77b69052e-55e72101468so11792561cf.0
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 06:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432577; x=1798037377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=d/62NxDXsGAS2ihgpwkJsd19RLVGGHHsEAl02XyNXv53pRwbGWNW34nZJnQPkWE4UT
         kTFw1J1yhlAeJ5384fi9TpVueCtyZWozPgKM5yleCggpgGYg9z/ImpstrIZYDTCF3WkF
         rpjKf9snAxAdj/T5B8VCB2G/6oo57DRZckpvKn+LxFxTlA/cHF/zhyepgUSll1aEbWsq
         CLHBKOTvSieV5r3sy6q2gFt0JDd6/TgkvA6s38lApday2WQjXOk1SinyGaPK5230/AaN
         576itnmNxQtYhogBT/ktF1vVlfpPGrX1yB4NBrn84QxPASLuaWMvcvGvcfORBigSsePu
         pIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432577; x=1798037377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=iHQ+IJk1im17QNLjXx2pZ9ussCvmWa26npUyGP0saSdKql24pOwXR2SyGLjckc/9y2
         G66M3JbLFcGos71gKPV3w31LUot1mSGPZ46PSR9Vst8rtpbljbJRNHyhz5tEc+cemxmk
         4/45jnI0LUvTU41+5dbc3a/1f8xdqFfsEykMb+hio1YkDKju37euMYQAewTwqczz1mWM
         JPE5dz81Z+VXVOa2t7E+tiLi4oKRVr8V4zo0n8Nl1vhnEE1IZ5oDYC0ewmyEIWT5J73G
         NrgvjQPG92UeHJpDBqUOpm9lsGiisnaJzxznJcRlqz/3zOW62noF80S99KJtWmaTl9XU
         /WmQ==
X-Forwarded-Encrypted: i=1; AL+hErFmj0qH7SJMYZAdTI/ZUkRBf7sZOcKIBmeqCMzChILLEfYCfMy9/9iCyTxH+dKCqL3JV/cp6nAciw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7xxrZDZrpr20qzigYjSpto417eRzERacU4fHUuzaZbLwksBZr
	mnW3YrhpuuEBPd25Fnh367Tc2jNTDI37hki1a43C/RZYPdgk1TZFVH2L
X-Gm-Gg: AZFdTZfOrTZhd+AICI8KTVwnJ0Hovny/fZk1EMvlLCS1JzWXcIGp0a1PwmhLK4PYj8R
	5NUw5FonlnzYf/MpCY4M/H14mHtWe5QPpa9lg7YHAwUCvmuyHTeykNC1Pp/BI+rSltKRf7AJgI3
	o2pE8p5v2aMyfDSWWfptC2HyOxncP0OHcDr/o3FJnWgN6aSHtaD7LOV456ToY/k90kKxJxFGWl8
	K/157c8rFyx920g/nDZiPKC9DyDa5abBtVwsK8Oq88F5n3JKEN1oYOxApVDPbSSvyYFb2QuuWI1
	JLU9TLnk5QslzwBzsd26kXmgjFiPOxy/svLM6tIEPrgF7z2NORhRuIAwDcn/HTDQyGBkDsT6Nk1
	/G6T3qyaPUZ2jkSCckCJ7+xOcv/Dd2zNLGZiKuVI7HR8hc5VjZpcpld9HQHMI3ZYsGT2alAaWzP
	HU486hE5fvzYOjdzJqZg7g4U/kXb5pHr6/KAPNe8c18cowsboDZM8SetS86kxLFYC+nJwNwY8GY
	HXKD/ZWANynx5fomijm0C0nKrxs9MEK+mw5AmaesMCSEEw39fZVNIKBFJfv5r8MxPATK8LZ0YFQ
	z6ZSAoAdbsLQpgIK/B+E+2V5cP9YxdLxrO01wik9wN+ua0mV5IEZCb7muw==
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr54118761cf.28.1797432577022;
        Wed, 16 Dec 2026 06:49:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm20550361cf.5.2026.12.16.06.49.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:49:36 -0800 (PST)
Message-ID: <88fbfe02-9089-4bc4-a811-cb62c9cdcbc4@gmail.com>
Date: Wed, 16 Dec 2026 09:49:35 -0500
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as argument on the command line as
> raw data.

Nit: this is a function argument, not the command line.

Otherwise looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
