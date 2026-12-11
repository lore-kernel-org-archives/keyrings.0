Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987298;
	b=AbinLQxmDXCBDNeXtBcewR/wV3Cuqc7WnoSgbAUezAKZ43kGifgk4TyVZsN0Odyxp+hR
	 CXj/i4e6lj16z4pXfg81pzw56rgzt+a2OSJ2ud8V6w/oQRFXo6+JBEOGd/3DyirB+HuNi
	 dBYCixx8JzU6TdVifv0qfAaNlG2lrik9nBtDeJ2xlqWP9sa5mEd5NgLhOSRt2gxUkWCP+
	 Ivm+JLmyXZN2EJuiwzS8Bsf0TVp/YTlDatH+t9KptuAmnrKgNV6r2jP4vnxXssayEHs38
	 BJwM/eYvDlurauPHewV+fPXn8iTujZkJbey9R6yWBsk3j3AQGZl6NdncQmEJBAtraSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
	b=tc4erNEhIL+gAh/TaIkJMuLN3v9h0JmQbNqC7tmj6vxkU5GH0Qp7ORenh/EhNfAzREpY
	 9UtKTHHQHwMmELgBB8FhQJXOA23bujPMdsq9gk7N3WPH2O2r6rSSj3ORSm62p+XyU/UE1
	 9oyok4FXXYcHD7ot976O5CPYMxOyWxQfREa5eb4RhHwQI8kQs26OgxIgkD4PhC1KwXQ4B
	 kJ0oYzPUsK43XBciXA7wSI+lOU/2pvj89B68AQdkXtd2+h0u8L7KPOG0xcyGLL+bP70Qb
	 pblNJGP9hw8/VnU1wQqJWLbqTUAQJCHsyiPDpMG9xFYwky2K/sKKpKvzEI5bj7ETR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD97FMBC;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437E8606A33C
	for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 11:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437E8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bD97FMBC
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so280274d50.1
        for <keyrings@vger.kernel.org>; Fri, 11 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987297; x=1797592097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=bD97FMBCV0ZyJTwk9otxTFne/1QvjAzHDvzO9qVXqcLL+vHH4V6w8bc/gF+ta3yzlv
         trM/KFTrdwCto7W9XOHBLuah2qioe7A9BvY2i37hrXW3+RZo3ghqIOdu3uFdYR/LgET/
         P4dLg/Fym/O0F+WJs+bsa9OBVHb8Pfwl1S1uzsZbb1DG/URvkDbwhBbTirWU6Sa8sOGX
         t7iGK3d1LLz7TaEIYtomABAWzW+HzR7Ql5ReoT1agTErjFnJMXDVe/znYpn5cZ/V2gY4
         oGTOCydFFy+ABx/vfIkd45LcriuOffWMSr5dzi5RRerKL1ALjtLgGNxaBfG9T9PnNDJ2
         gwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987297; x=1797592097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=MFtSmqRR+60nxRjCHdbEWB3pJUTf/Wp84qo0m/vFiOWJogLgM7l7jHjN4Tlqm+30D7
         LGJRY0bwJbKn0bWig5bq1luy29HDf07zfbr8XAVG7Efz00CAcZGvrLoPhgoRA632kDmm
         IZHpXe6KruYdgVIPnWVDruc2FaWeHtxdihkb0RBKkemo2p/YvNsMCp+YrF3D/sHasKxf
         WtOQqZ6OwmGHDLR4xJydAprBeN2pvTGEbmIOYOVOV9xkwEucJhMhefRR0KD7Cr2+F07s
         o5+AdTGeywwZfJLXS2bOtJCkxJuB8V/JmyoYQQZt3FX8YDSADq3LqjxTENea+OFkqJ/P
         0QCA==
X-Forwarded-Encrypted: i=1; AL+hErG2JPkBkj5tlUVt60lA4L2NVdNU6MrXPcLtPY/+Mrx3r6pR0NJoNK0O7nKGR0sAiageIgwb2bH4Xw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9JZWoNuSY3jCqyYeyJ6VYXtPgHn82KLwNUjmAgEKSkqiqrD7N5
	ajn4tD1/wjIjaVHjbsXcHZyF3i/W5gSkioa672vBcRUa+/H7orKtJLJB
X-Gm-Gg: AZFdTZeONuDHalo6ajhDZoiXG+2XqQQSkYbzUhjt6/i7Ea7JIbWIOW+GfsIJ0+tXv7+
	iGEoFcoqJmktSnZkjjUzNdg3SIuZHmHoe2iMHqTTGrmzbwjESNqif/FOdvenR+stN0tULVFucY/
	M8cOBEAyWmcEi1tsdpR+NXK2mfjm9oTXXkEEVeZ7RTQtp15ojqOfGBFGbQ92MtFeLur8/vwMvih
	MUxI1SaoHJIYMLvrYy10a8uFwH+4TElu5D2VUxE/PJlnL4ZhGzTj9I8Vc8CycdCBg9H31qvkfKR
	RZM0psnl2UDoR7WeFh8qTIJIpsHCcecWYiz1pAd4tzl4R6f0lcDEK+5qK/QNhFRh5WU4EN7iRTa
	G8qX+rbsWe8FWRxUWUGylVq0CORy/oNWqL0rTSwkbZgA2Pr0I9VQb17KgD/qAFueWi6t0Fdmo7W
	VXG4qR1byW++KDguU0+Y8pcDtVC7LE03Dcu7QNy04Of0XGKd5C/pLKkvtqBUV19Lyz4Vh7N66LO
	x2oru+rtrIbhKPEcQltVpv4qaQcoermA70nPiZaRbD0CoQ8HAKodRd0EEby7Je3I7QAntek8DkO
	AplwWhAeAMasEDh/YNK7RsB19FS+63MyFk0=
X-Received: by 2002:a05:690e:43d3:b0:67d:a6fc:6ba9 with SMTP id 956f58d0204a3-680501f7f35mr813154d50.106.1796987297116;
        Fri, 11 Dec 2026 03:08:17 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050aec61esm1072184d50.10.2026.12.11.03.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <0cb6c36f-90cb-4bd2-a302-d12af9761b4d@gmail.com>
Date: Fri, 11 Dec 2026 06:08:16 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@suse.de>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <20261211022427.GA2514083@google.com>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211022427.GA2514083@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 21:24, Eric Biggers wrote:
> - For external rotation on the host, userspace can scan sysfs for
>   controllers matching the rotated key and write the key serial.
[...]
>   The only case where keyctl update avoids touching sysfs is if you
>   wait for controllers to reconnect on their own.

That case is the main one for us. A path failure or a target reboot
makes controllers reconnect, and each reconnect authenticates again.
If the kernel holds the key, a rotated key reaches every controller at
its next authentication, without any action from userspace.

nvme-keysd does not know which controllers use a key, by design. It
only loads keys into the keyring. nvme-discoverd creates connections
at any time, so a sysfs scan by nvme-keysd races with new connects, as
you wrote. Holding 'struct key' avoids that race.

So I would prefer that the kernel keeps the 'struct key' reference,
as Hannes proposes.

> - ".nvme" key description lookup should be dropped.  Userspace can
>   resolve descriptions to serials.
[...]
> - Overloading the host's dhchap_secret and the target's dhchap_key with
>   serials, descriptions, and raw secrets creates parsing ambiguities.
>   Separate key-serial options like tls_key=%d would be much cleaner.

Both are fine for us. libnvme will resolve the key name to a serial
and pass it in the new option. The new option also lets libnvme detect
kernel support.

> - "dhchap" keys should be write-only, with no ->read method.

Fine for keys loaded by nvme-keysd. nvme-keysd never reads them back.

> - Key lookup should use lookup_user_key(serial, 0, KEY_NEED_SEARCH) so
>   permission checks aren't bypassed.

Agreed. nvme-keysd will then add search permission for the key owner
(KEY_USR_SEARCH). By default only a possessor of the key has search
permission, and the connecting process does not possess a key that is
linked only into ".nvme".

Martin
