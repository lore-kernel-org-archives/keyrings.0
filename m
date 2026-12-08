Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720131;
	b=sZGUBB2h73WNwDyBzftzz5hSaRuNwz/I8tTS3ZXTQ8tF/7t7HlK6DaSWwuRknBfwI5pL
	 ZNkb/egwb0p1E5pnC93+IZJyVtCncMPPOMEzJkmoOfbmxdGbHoAFwKi6pxN2Kh3+nVAPs
	 FmjAdXuiGWZW9RVUpc1QD0Bt9ZBHMOhzFSmQjV4aUkyf8aBVbwKbaf+bTvxOlDGIByK40
	 9H5wWH7zkE1Cvof2By/djeNv7yv4LtLdbqXgT9LMP1NEcReJO1khh1LWE35SjJzI4AyAf
	 aTXToEJZ7pKwrxmCj46P7mzuNcoaNyXqyWXYvbzCYQZ5w1sSmI86X3gd30Jp/u4U5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=deYg6IfNNydaNaiGsLVrPY92DokHER/3jS3qI3vD/mBD23hg0hMBmfCPDkBmX8Tq3xMS
	 co41bsSFjAENJag+gNbstvexB4IgoD3PsX5L9a5j8cLtiYtMeb2RbCPeroEXDXj4g6JfR
	 oiyuYqITSq4R7fId1oKBIoA4gqqNQtWZu4p5L75MwBe0ByAreM1L4yl7nTiI8tBDq+ejO
	 gIcTm12SyuC+oxQ1bKEAdwWG+xyg79XymjfQVTXsB8aJtqU/B5bsGA9cm63rs0aBoDiUL
	 0qF9aIXUE6RMtJWiKKOENV9BVhXKwuXa5MPV7uQg3IUGjMcAoby1mxhr1odPqlMiBlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793A9606A33A
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso7682453eec.0
        for <keyrings@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=2i5qqRUaAphVtVBBvl2k+wDnDJuHbX7M38nmtPmg0lbqV4kVux5Wp9U0dwo/wif2in
         3rUnzbFTK3mTylAbG3h8mkXnRc5NZMuNAj2I4oSRztEcE8OtTWnFbdNdaHbmAmwroVo0
         ZSS//7wdX7A63k993Ad804ZUZFKpRfnzrWDal3ITgA0PsQIAIiRGoKdhbT9DIo5aRaCv
         j5Q9kuFPZO5LiB4yiHe11v4y21+OIq+1gUl+a+72K4SKm1p5qBxSWQt6I9gWQ1E6r2dq
         hTBVBHMRG4pcqSuDkJEZMa2ApMwgF4RDAx15rSZFgIIqqEfxNWCUrB0UY1dKiFkHVkKU
         O0fA==
X-Forwarded-Encrypted: i=1; AL+hErHSSCxPu6ajWEY0UnMwg7UhzZR4IkFtMZ+VuhdUDkN34j0u7s/iH/ANK7vTLsFY3HcOVN5pqfauJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwmb7oab96ivN66rpE348DQClpoX8ZPAjhprf7wrrKxweAVlaw
	NwX4cbPmbPdNRMaIYfc2tP49pZs35MHCZNtxNCiwCViSieIufYlX1Fk=
X-Gm-Gg: AZFdTZdT30FHXbgTzxgncaFgYhq18RE1l6cDVir+Zo3BR5FlkU9a9ZaUOe+qnDqm00G
	zfJlPNImCamB2ZtfSVAcOeg4DUUtBEuGGAo8jipfkqAhYcoHPNIjA4zQnCkErExGUo4m22ti2JB
	fujK424WtNuLDyVTiHP+Qrb6jnEzoWsLNgQNZcymghJOZqVjAWrWoDfa5eoa0+moqNVkAN79J5k
	or1wIvpTRA5eYNCReNnqwJns6gR/p8Zk7JcZ1wKA0nanJrG6+eERpKOpgCrhzsHT2K3yFpgM1LV
	kDHJzMyCukzZ4OKAnmml5ekfqKkXL0vmOI1pgpveF/F4BHdoR78wS56yMaGUWW8rv+JArf5dsAt
	vGHBmDmvxZxlLDwOE74dD0MJ0YYHPriffek5hXXHOiW5M9PbcFl0RHkdVDTsFXau+iCStAvCtKz
	hAIhM34XrgDgBOXK58LPjaMPBR2lDJrmau9L9Y4PPSAjMGm/qONV7816z/ZLRCB+A0x8ubdr9Zd
	ApDqM4ybEbNZr72jGgrg38SfPhpTLbZrZueJrFREZdJTOIhNdyhyg4s5UTTlMqBYweEJDiFw9+L
	isIFbuyHPNKE0iueFe4G5UbuMno4EsSsoNYKWE4Nojhi5nXQ7wwPZWYGMJRfH51KiA==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
