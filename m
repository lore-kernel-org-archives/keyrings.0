Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432698;
	b=Wr00RX333eTO0rCtDCY9BN5s8KPQWEbVJreY976WhvUV9UR81mthXTZn1ru1IysmFLrG
	 BXd1+JMn3qYwyA8Fb0DXMv57TAnCSSbNrcjH2j5R1KjWzrCKfw7+MQX2cS/1JTM5JEzIZ
	 3tx+6GnC8+wB0GmV66whWxUwXHGLtV6H05Q5adVJqiQidVCW9Eclsoq5cITPE6l3TLUEb
	 zrwVRasNt+YDqSo2ZiFnGTgeNkSUqluAoR2LX7Q2bg4Fwz1CmX5jbvEmz4BJsiMEFLEjS
	 viNgvxt7+lvHe3+E84pv3jEPqVaGvigahNfkNBFYL10rRP/xlh8GI9JP2ARSaqiVs1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
	b=xuSiznkTuYMVQuEtXScBjZM7e3EyeriquV1PQUGS9mAgyTh+k8z0XF+SSGcxjpFpI2X6
	 KhBc/csskSGFHYJmdld4wLk3NJgxKa9ZJU+d1uvlQBWnYna8ynip/IIs5Ep4Q7sNQppyH
	 8e67gWuHVkLtkrP92ZohKm/8YOo9J+awaWM9OPhKwTnVudFtnt94kygxKGwKOfZy3lQXT
	 OE9k24FM3T7Zf+ZwSbKqHOrcBFSt2llF9ndOFcpvkHgELZn1hckh4i50ZMPR9tp9U1zwr
	 +ilz1KWjIh1taxIfGWVmaHVETn/KTpSYlqiyZscS8RbP+G4Od86GPu89oKdmx7qlEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tUxFN/KL";
	arc=none smtp.remote-ip=74.125.230.198
Received: from mail-qk2-f6.google.com (mail-qk2-f6.google.com [74.125.230.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007E606A320
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 14:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9007E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUxFN/KL
Received: by mail-qk2-f6.google.com with SMTP id d75a77b69052e-55eda923c3aso13826951cf.0
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 06:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432697; x=1798037497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=tUxFN/KLJ4wUzyEEgmEahf/8VJysWVLY97G6KUCu5hwNwifQ9cU3ab+hM8Qk0wdkg2
         XeTD8YSn5pwgj/8IgwuxsrVje6saQqabdfLC+Q3NceT68CdtuqgFMMEdHeyoZFAwqJhK
         QzxIPh4pDg/2g+4gMBEAZNgrGKMZ4+v1MLH9+GLZM0aKDWQ9F8vQ72nnYxcMW/apj6CY
         ZPC8hygXokZkV52sw6tx4dMmqx8x9qe+wo1NQvC3j36c9ONCMzv6CXlp/cNjfpH966Gc
         9iBT4mJkOVFfPUsDRyKFZmtwRdhIo2ELUqMaCsOOPa1sS8CvoGd8tmKagzRDbKB1UkXj
         mwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432697; x=1798037497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=cYaD3LzNTDqzg84YYS3KwpOLZvw5ONZOezyMSyqiObvprxm3hexBFq6oHUohwKmCiB
         Nx0ZBhkWEtGGqSUH4amwNpDEWTlkDWlXHbHNBWBXXeoVkblzWh/wecMSJEmIjSSH+g5A
         2vMlMtRzGJrGUFVUy4leyBERPeZbdpp5ibTKm2LEbtTZinmKLOjYDfwIap4zI3LOup/2
         E8cHx/UCBCZVbd8sgQrR3Cpb/dZ4qxdiKfe541BMv38tUDqFCN5aA/Vme6q9KyzXekz+
         d4qsBoPQzU1oeHUvChbP2G2BBkCV7+3x2a2uzIEpoyKg+KjTKy/hhx1LZjhjtNDtjPdq
         rylw==
X-Forwarded-Encrypted: i=1; AL+hErHWeTrqyc/8j9B2kp5Kw/XEArESRUHInDU3XqAX8atRoyZLfBdqWduZH9N0/Orx5CNOwto44bj6Zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgSPKb4bJgcAQjo4JknNwwdqAdt16wK41wT5Xdu9ccRd7qg2NS
	IkLjUpqNIQyc+vUfjPDEn2vZ8gymcnNCJn0ejTefIRz9fOoub6sFGZ5F
X-Gm-Gg: AZFdTZcHoRiosX5xYjT6dSwkRoLluTs11AWcB0zw32ZJV/bq4qX4Q9L2hw4C95SwmIu
	VZi1hqUTAgmPRuz7pEjtwVhAOqJEElWhLwnvpMxm2AylDnadc3ZsuzJKpZTJiN6ECnVVdY4u/P5
	P+0UD9G8/3YjX0iRvLr7U2gtKpsoQjjcVRourKfGh2kR+z5ZPU5e0fbp4Nnu/ibVWdPXo9FRXw2
	LO0g8sKWH1zxUCgBUWPOE698wSo8QFKmWwzmNrVBKSS9WyZ+HCv+TiK0KWbn82meZkKD2hpOvjI
	zvS38zU2eJX0/c+qq0p/7MjaRxTPcNNugLXvjQ/0h/vnQ6+Z1Q4EJk7qgO+HzpSFAz66ZqDFvYo
	HVgxdr4DYyRQIn7R5sGRwoXgBfYloqQi/aA/LbgsvUrst1zc6oLSuALLbsbZ2JNC4W808GkB/ra
	hLGMkEWfpAnao/oKik4LMalezHHiqqthXH6gLPFJTZerdb7Brpp2tCIdy7543hmmYxSJ73V82F6
	ivzpIGmoJlxzyJtm9BaEAyZJ7eaFinOkhvam1HfmSBBL42nlXzg9BwVg76vhdSlyt6AvntMTvwU
	tyI2rMMwXuxXQ6su+VwzL/MgbC/P5Fy1Hdcw9DJuKZobvqfXK8AguKOSEAgISUn7M/C+VALUG4w
	D8NU=
X-Received: by 2002:a05:620a:28c7:b0:94c:96cb:96e1 with SMTP id af79cd13be357-94d45a26bb2mr526565585a.10.1797432697459;
        Wed, 16 Dec 2026 06:51:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f985sm195324785a.22.2026.12.16.06.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:51:36 -0800 (PST)
Message-ID: <828e1a80-ef34-4575-9649-8527101c683f@gmail.com>
Date: Wed, 16 Dec 2026 09:51:35 -0500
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
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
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
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.

Looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
