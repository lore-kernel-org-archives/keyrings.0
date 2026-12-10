Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917168;
	b=moTeyre1rzk2qWhq7JDaRwnVOGHb1KF/zRTV8fdc8A8vkcKv+1eZ2YwE4W6j9PRueCJZ
	 XYUD6HE83BzrStRHmlfeobr1YAOsxLEmh74SlqSpT3WXGOAd9Ys24c5hm6/14Ljy3W+iK
	 wbnQddS/oEDlx/awpy7vD6NH03dIBgwTSYqUMWIl8EVFi2gC56Wv2AslMLZdYnbrG6J64
	 BwGwLr/p9i/Rc1Zp5p10JZdrVCACyRa2WY8XR2lCZ4Hrk71c3QFxmGdhNAVARFquc6ND8
	 Hd7csDfUrPCSPk+aetn2O6fV80K6yQElsIc9FwKVzfV7w9sHEJnSsPSIcPeqHrOz7Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
	b=4wIipiz0YpMOYDZs7qDzEqsc39xCHNBVKu2qg0lmUR8+J0BgB48jZRcTvELJE/aVFA8x
	 CSPLm8fcQ1jJc8nMLT3QurChv0hqwW4TGa2kcmaE88PCXsUVD9iAClPtx5jvBmW8BA6rw
	 JrSY90LWi/ONnrwqx0x1kDUCZbzi7R/g4PMxluZ3kGgMtCoS52nuwdtZIN6H6/hIa485d
	 CJTTh0+VUtWjr5/TJZTTKsEtxkV+sVEFZjQTnyagzO8xVeX5vuQax05QEbGCgNDkj1M5k
	 DCunheY2k+Zk5xSztAPiy55Pm0mxqBxEu7DsI2ASmmbPoz8kgpX++eVnUii4bupqIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D8F606A6B6
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 15:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D8F606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67de22b31edso877585d50.0
        for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917167; x=1797521967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=o9gu+42i5jey9CKSCjggoaTjtdM2k0Oux9NoiAwzTqeOkwV+JREPumjWDa5O+TZ2wI
         a+d+2xCQuWPXVXNhHlWYVcq0AA5Dd5LIL3VZCaMb9bbQhe72W6r0NXt/vu/SotGLpsjV
         FTvvB/uZtr9zakzs7PwI1tMXwiWPk5q99jSSWeAJgGtMD4hTb607NqN+3rVwz+e9prrs
         PzWhwIELS45NMZ2nfmB2OQDGgxZkmA/cimBXIylTt/TglEsyJnfuD6JmIFfen+N/QDcN
         Mo5b5HT6TU1/PA6yZL32RYOgGIMy1z4Z7BG207OYtEntj+7P6ni+fpQJETCFY31FLQbq
         RZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917167; x=1797521967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=W0mKN5TSQxNd61Bj57V1gcGVaIurFk6dla2Dw9Dq1Saw/yU4EvceLVzI5bCVqqxl2F
         8GZlTflsz9uY4MTYW8CjeQNzkD2dQ8twDdGPyvgQ/5dCi+j/QJhTcPyWqQPTWFm50Zmb
         hn+jCMvCaKd5+tG5NNNNV1y2DzdKGLHmoib4BHHZ3WsLtpOsUNaV5gXm10gQNrN9KDpo
         Ee/zNpPgrYWVExjKcoE4Rmlz2pMpj9HSyiXyn32WB7r8UWSvLD/dLYehTpyjtM4QWpuv
         enTpAxHrhYsQjCpDdnGAQEFU8VEb01HyFBgSI0M03sfrq7WaCdrmwnpgm6q3siBR3CQB
         BIow==
X-Forwarded-Encrypted: i=1; AL+hErFLLTuBOyqAZrHuuQYTapo9EeJMgH7ZC+tEd0Xoo8LSLpEtdZrrp8GDTFothuHXIy+uOp8+LPey3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9yViCbW0OxQpT7e7pmF5kfAluH+SyEZuwd+7kZaQ7igZ8ND6Pu
	683r+Tiaaqam9z4qN5NAsRWf3wB2IiPcJkzPaA9nk2h9S5z4l6EUhX/Z
X-Gm-Gg: AZFdTZfw9GtM+M4+8fDlpY4P11wp+k1iaGgExhS384sZpM+d15plMj9e8+atf4mP+/L
	5eRssTBeitgPOyqdwUXx9YYONynRo1FU+GgnEtrwMXboenim68+zpYLOt4Jv12BRQGPoJkIcnrD
	qFdgKLTUQPowmdETjhtBWb71aYljueYTNJYxZfykRl9zUruXDo4WrljfHwKZYNtKkuZ8gV5oy1H
	yzUE/rO5jfUWPRwaazfEp7tNELlLPtP8yqMyg0PIIFa0bz2qj9UJMid6JP5Vii2oi/KgPjrW19J
	yj20B/+nHs1PD9eMZ83l7utXy/+8WGihLbAHqIidVYOsutW2/U89yDdEQ/ZmSpgx/04i9VGT8gL
	0q3v1bbocdf2SbcwKSA4DTN3RH4zU9mSsDrHg4peDtYqdvcVirV4znpceah/VWhLmUOWoX6JMTV
	yVS8mbcWeMAF4AKCM8sHYsrFnpGum0T609PO40j0gMba7FyVuc5uRwDPwzXsDSL38GnYv/r+1f0
	QeAE36miqgZLUIl/uBnLzdbVxLOv6R11Tc4YHNlfFzmsE923HgtBxxakn7J0eyrxQy+92HPWwOv
	dUYnhrNd64KRx5EuJoR8kUcgoiIOViE0+Po=
X-Received: by 2002:a05:690e:1286:b0:67e:8104:676c with SMTP id 956f58d0204a3-6802db11579mr3509599d50.85.1796917166693;
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm3011696d50.19.2026.12.10.07.39.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Message-ID: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Date: Thu, 10 Dec 2026 10:39:25 -0500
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
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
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
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 07:21, Hannes Reinecke wrote:
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -166,7 +166,9 @@ Description:
>  What:                /sys/class/nvme/nvmeX/dhchap_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_key
>  What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>  Date:                June 2022
>  KernelVersion:       6.0

Hannes,

I would like to come back to the names of dhchap_key and
dhchap_ctrl_key.

They are new ABI, and the file is Documentation/ABI/stable. After the
merge, the names cannot change any more. Before the merge, a rename
costs nothing.

I see two reasons to use kxchap_key and kxchap_ctrl_key:

- Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
  use the current name.
- nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
  they hold the secret itself. In host sysfs, the same names would
  hold the key serial. The same name with two meanings will confuse
  users.

The existing dhchap_secret and dhchap_ctrl_secret attributes keep
their names, of course.

Also, the new attributes are added to the existing dhchap_secret
entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
the documentation says that the new attributes exist since 6.0. A
separate entry for the new attributes would give them the correct
date and kernel version.

Martin
