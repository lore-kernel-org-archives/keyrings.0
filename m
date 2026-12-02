Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217617;
	b=CbZD4j+n74Jm6grnGjDQS4KWMhTS6x+WyuRzKFTo3ECiQkVefbj0rdhePKJ3vNcsjA6A
	 9ghahxwlPQUsUAyMHvNXV17pyy8eG8SYaTHU41yu4gFMFkCMsj3fd0S3l53kfV8QDIqV5
	 8UAuRc6gj3URkOCaTwQGvkHtuDOZYOrFPys0KqifC2cuMMzVt+yivm8/ycGcC/OC4ldpg
	 GOL+5iTFj0uGOyy2aZvxbLmwTR37jmV/twlvbJItaI7+F8FpI8aLwTYIMl6cE91at8Ax1
	 oZMWaY+oHz6iNuPHeyXhtcR6za6NDbYjRSqVNam18hxtrvMVoQlubPvQcnk2LQhZqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
	b=IEPDzKO9P3dPvecjXMzSZpgMwk7UGSUzCXKEQlcjlGi+A5bv61Itj9tJA5nUGiB1upx1
	 yeoQ2fD8y3DiAcdafeORX/mbGVoY3jm59slmSoEuohQKZRxLr0yPrwa7BgpkVD4EJrmlG
	 7PmBIlFPcbdeJzFMFZMnrinW5fg8JbgSsbuHCCt6N4YyQieviokvpwIVwCUTKR1UdQ6ca
	 /uEgcmv0a1Gb/o7Ov2VIuC5GdYbhtrJWHhse6EMhPWTdFrcfBkao2DYg/hpc4ZwKeZNZy
	 OiYIZiPg/D6bvuQyFfBFahoJV53aLuqISIEGEwXuHwKhhJXSe/1yYzx1cmbVRw1tO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A704606A325
	for <keyrings@vger.kernel.org>; Wed,  2 Dec 2026 13:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A704606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMTwJ7lU
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4cc095c0bso21409157b3.1
        for <keyrings@vger.kernel.org>; Wed, 02 Dec 2026 05:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217616; x=1796822416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=nMTwJ7lUwJPBKx6uTxOwAMU877UEq+tbiLB/OtqXsizkRwbGYcq//wOknUWkPMis31
         ci0237wKhbH+0HiseglH4WpSAuiV3Hhwk3b/r+6iSsRtUOdWua+3IfAAHbUlmY6w8viC
         feGs2/7hw6LNXC/CYnj6PkYS3CrA2y5pWvNV2T9SMEHzOj8W+IkbUytADRyt7fM5wiT/
         DsKDY6FWJEwzcKc7R70xCKSG5W2EKZhUmSxZWatT7oJcVxlrRS5MFyRclL5fj6HqoGOM
         eFBJWlEaLP2ckVbQH5T2z455qJM2eERyo+8MUALXpd+nnto8pMWxpLpAwLodJB+5g8kp
         JnKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217616; x=1796822416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=hKNdugH5/wlVixDUdq+X0Zy+ymRnJ2jMKwI6t31ZJ67nsWh8gNurXheJgvHkuisijL
         ZR/eCCrupVonibiWTvz0kDekQCGmKC3CG0OW0t7Truy9tiNt5brirBSw1F2Uc0WyHC5t
         K6N5bLSp7x++Hi/mMBO862ma/izf7FA1sKJikyFUdh7t1/Q/G9kXwsTBmyfa02mDJML/
         P638HSuTrc0mQ0krRn4q5hWOrND7Lk6Ep3fw7U3tTW5gRWAYWo3Po3L7N5i2h+PP8hTG
         HWat1AnwM2/FFQVQYGtdizwj7bKzPYHZa4+eZUyIOcR61qhExJil+ENE7/s3uftaJxfK
         BI5A==
X-Forwarded-Encrypted: i=1; AL+hErFm+miWNUT+Iu+TvznQLimQvzxuI/gf2h7aqF6x0y8I2uUgINHrDjCaTlG5SbSVymmtA70QFr0gUw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/H0besqPAwEUz3+5/p/nGui/6ka4ovnhParE7LU9pjpZcVvmC9
	idwfwn7B6B7wdnufNLqwu5IIGfLai23cqcWMJsFm5zm71vSH5tYRJqGP
X-Gm-Gg: AZFdTZf78xeLbu/yWdNf7d/a4qsURm+egn1yQVEDEPv12DkMy65MpB/V+es4LNdSh2I
	BCWVDOSTg1JnFRNagYFHRzSpYaQFHQ863OuRgpiFRa6ZzhOhovC8HEzCtK07/4WYGm+300N+4IS
	pLeOTTl/tbaEbiuaQz6MubA3XDIG5YWoZkve/U0kgDTiZh2wcY56EeCGmZaLdumEkeK9vvQ7D9n
	czUP4v9jfgvvTSvMFoohaBpSBQiqSVE/S80YU+KTye+bbW5cw4Q+wW8mBHcgAxS0p2TtT6NvDzM
	8b5Z6emvCyGNrrKdB/OBQ2mLDd0QB/L+BPoGJilDSw07ADFlRm/j3Imx5Enbz6ERD6lQoem5834
	hHYxlP/ulsNd76mHoZNLD3yGxQGoky7a3NrUI6IIUBiWGoNokcSWZn5XnZjXJp5LLUesTvcFopF
	v30HoeAKPR0frsQk6nDvRqiywHwijquxdQYWRPfJIKgc7xdCdsLC3HBFF5apow8yEjL/47uiWI0
	D7LnjQ1eWsjPxhUKYb9vaov6p/lY2BbtEF7Fa3E9lsHcyhE35CcDfWKWgTr+k0g+VKlr8LE3yv1
	cbVnYm4N0f5aJiQBhqcp27RGuoDNoTVrqQ==
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b5204f1269mr157262797b3.56.1796217616215;
        Wed, 02 Dec 2026 05:20:16 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5c4a41536sm32504217b3.43.2026.12.02.05.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:20:15 -0800 (PST)
Message-ID: <1476db26-db6b-4c2a-9c50-22081a6b3e70@gmail.com>
Date: Wed, 2 Dec 2026 08:20:14 -0500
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
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
 <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
 <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
 <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 07:58, Hannes Reinecke wrote:
> True; but I'd rather defer the naming change to a different
> patchset. Lumping it together with this one will get too
> confusing.

I meant only the two new attributes from 07/14. The existing
attributes keep their names. A later patchset can only add
kxchap_key next to dhchap_key, because a released sysfs name
cannot be removed. But if you prefer to keep dhchap_key, I can
live with that. It's just a name... ;-)

Martin
