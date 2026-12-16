Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432657;
	b=E1sWKKe+9lFyr7NJu7sNpsv/QFsQz7NbTNPYQxbmVqPM0xSTchgwlWafNozDyJ6fbino
	 h74Eh6tqrGxxh2Qh6JUxdqXYmIVk6OaavH87XN5qa8sOwH3VtEk2XQel9J6FieVNVA92c
	 Xd4yGPKP3L0D+y3oiLZGqH8Unii3Muw9SL9RIg9u+ZOXlCVGRNw19FiKizbtyM691ggSF
	 RUfrglDM7SQyHhjC9YeXfKGm/oF7Grxjxuao+xGx/qViki03uDgLrVAhUISqp6i8zb2uj
	 uj1XMj0SrDDROqP6M2R+jwr3XdlLnGRh+d3OlDqLav8egV4rcEAP5qmVCiFq3LbAylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
	b=T7YnSaF3EvPtVRQnMuXEZlM2YXXQqLs5E2RaQw/fGc6FnVGPPFuosqho+gixrmCG2Wkv
	 Fsk0YRr9F4GFPxjNrbMCNcWx2/MNz3ipTPl9f6u81k66MIEHkUfpyuNl/kAZdxz1n3fR6
	 7BwyPiuKOqI7wS/FXUaNdYPxFbscvmBqVXuAN9gQUveV/Ut6vspPWwI6Sx6e7/WRVKqz6
	 oJe8cJ/LrULS986Cm7D6DftoG/WLuxOP444ki6JjrAHNegQO/8qbal3L6Xu2LP6jsWMEP
	 no38LOnod4bqXcm/fMXQR/AnLbrSw+YLbVUsnLSzhYxvO0nErrKcIimn1XAiF+TzAIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk;
	arc=none smtp.remote-ip=74.125.230.196
Received: from mail-qk2-f4.google.com (mail-qk2-f4.google.com [74.125.230.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56A2606A321
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 14:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk
Received: by mail-qk2-f4.google.com with SMTP id af79cd13be357-94ca767d7a3so113513885a.1
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 06:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432656; x=1798037456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=c5n0zTNkjXBN5R0hSazK3/BA9suUM58twv7eEGJ5sEZBG0XTFXYQtM5J7iKF9XE6Kx
         CKF4BTLyAmm9nWKNja2vNq169XwUdQa+7qEsmD16MaNbklGHp3MP/IJ07aEJrB6zECpr
         S1lp8TiKsMw+e6dcRicMDL8fvS7drKd7nbhkyuwyPJQN1y/WcAr+k0ZktGG88gs9HPj8
         eN7ukiPy5Jc0TvRVzDGaMGOwFSaKCCaZVuYw0d2Tt+Q4ho82Km0dV4eX0zIFJzjFi2KO
         yw5U0sgnEa8IDZnAbsiqG12FNZb4tELpw/trbFXi7YEwrrjUr5s+tGRrHbd0TS1OXP38
         9YNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432656; x=1798037456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=hrzAMkPoFeTujmxiRd1q+c4rThfYADIElQmk/9pG16h1ViL1OGxmDEaRfh323R+auN
         Hrx911M4UmpKU24k0JRBihb/2SJp09q6Zia9MmvdvyuvA9RAc6vrjW/HeMsvKUQDf7lY
         O2d0hew89T08W9cp/WG2DOvvY/BrGcpzjwLBDnFaowfBLLuu24KkuUljYrCY8oNL0dyV
         JVYlB1Pa4lyB+Pb1nfOOX3Mbc8k7w0vdEorNFOIww2y4GzhnTfSKAYXd4eXVREcWMBOJ
         3LPFsNAMiweequ9oDpvPm+1lhfihnR9XgGXfhu9MIGvJ6V2zdA5mgZ/ZDUxTvplfmRpW
         Wrkg==
X-Forwarded-Encrypted: i=1; AL+hErGC1aCKGHkciizNadqyIujHXpmhXIHEN8ibgPRTm0sLnO9S+9+oIJcFNpLKKnCYRXRsFj6xTFFqNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxOgSdGZtl8neDVoDfJ3p4qrILX7nm/eN4IL0z1eicCJzj6b/9
	iNJI5mMe0LXDILNHEFRgA2VvueRimp2dIddgfBnArwUZGBFvNepA3wlO
X-Gm-Gg: AZFdTZcD0tTt3ZbbjliJNXRgeqrMJ6X0NGzyaOShltPRPvpwmntl8unhzqNrYKy40sU
	1cbBs4RsqRnAWiONsQkf23+NUXuRP2TB/sbwL4/O4KSJmLKFcjgv9PC9LwHUUfQFh/MOsQovL92
	w4tvmQ97Eyj8hewvLm3CDcYnRsMwezVmdeHx9+MLcxAUVN50CBGfBkLAhLoYITTVrycmhrPpQ4X
	E93R8krzh0lKxdDC4LI2w/mMJgN//4Sbwp/W8NEx4n3GkjKYW7/goWD9OwTOZ0+ejnkEqxV8Ty6
	80HF3nC7mEXDcYD1yArp7mipxFMY/NoyOU0mVnQY/nBmbQfR7pcRAKL7FUgvwwR8MNIhi1KLxGS
	7yE7OrxVoYjYZ5KskSbZC/AeAss/Fk7GAFosdOCY6UM7KwW1W7BKykJf5dZTYeHm+pkCrPxnCTe
	gfeKse4w2XEhYfCO30ciH1BWXhpf9V0rmtekzholBfdDhAcPB57BwzRgv5U2ILqrcm8/UkONviH
	34/h3mISJ8dBMLNj1U0VC6I0N5ZkWTqZRX5KdIksEJPFKXmUPqLFJNhZ5eOkXVddf/2CaBEymmX
	29gycld+P5jBUwU1/SH7XUqAdMS1Axsone+JG3BPPjy69iVy2f2r7GzoFQ==
X-Received: by 2002:a05:620a:4550:b0:94c:981a:7431 with SMTP id af79cd13be357-94d807173c1mr376026985a.53.1797432655707;
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm20242666d6.15.2026.12.16.06.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Message-ID: <8f57a7ac-ebf4-498b-a06f-96b52689fed7@gmail.com>
Date: Wed, 16 Dec 2026 09:50:54 -0500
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
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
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
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.

Looks good, also with the seq_file.h include removed.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

