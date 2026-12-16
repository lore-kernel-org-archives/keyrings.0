Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447626;
	b=vI6bLDNtw9xlXVeUVK9OMcS2nWD3exCtdbWWR1YM/9NVmnnuvUUiUwuI7ig610/sJ+GH
	 ca/ANsHmEslTs0HoRqMsLwc99UGkEq+eLKaf+RkJP9WJmhhlecGQUDjoO0BYxAIARRif2
	 n5VrSusynJQgMl+CQK/hWH3Y0i0/b3UmF7z+aZyoIzt1za5HvMIcT7hyXgMwb5pcEkos0
	 HG2yrYeyPvZYHETkYqgiElOq7buvlQ73BzIWjUDB9fTt7ZPUm+5yo7uzVAFXxY6rIC/4K
	 hzs7abMtz2eW8xnv+kU0DUXyyYwD6GJgdUcE9G0/u64rdmbwkRSrHCtQEsJvARA77sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
	b=s/F+D0FFuDuvLWWI5LGo97spG7ApEDyeIq1Vy8cstnaZ9aRo/DLrgF9OL8dBVX+4lkBD
	 COx4ZRz7rIaWXVIG57Q6SfT/Zk1Us+0tWnWGYHY17HIsnQ2e5aRpeXnsTVPVY7BATvUFc
	 DtoD0MxAF4GkpeB5GXkLVID9bAW/5bpvhVqtGJ9++rG9bi6dDdb+8Ke0fLxXuZG6B/BD4
	 idWMu0QqIYE6xgoZitstiL9kCdKzlByn/4rDBQaJok3hiVS1oatNv2AwQBfyGoaaPGdeZ
	 /XK1J4IMCHvYcx1Svxpq5LzZNyCFgftQc3phuYrU8pFI6vTZz6egzlTxJsbhePZY2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28294606A685
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 19:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28294606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvwwyg58
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-9243f3868b0so3140486d6.1
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 11:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447616; x=1798052416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=kvwwyg58gwdtYw2lC3OGc8d4Eg6cRZ1Gwp+2E3M2wHLIugsL7G21myLHgr8BXqWg27
         PdAN70C9toMXfzDLjdHkGh9Arjwl8kn7bxj+10vBVeuICs1UfzT+cGzAo+cbUeOk0i/t
         qNvY1D5P81YNL1e70kxKaaTnp4u1P+5kFfd0OMbnV8Q1QZeU37PCtLdhujt1k6ZML9ey
         FEq3Sy2NsDGK5Nr0+lEsiGW5guWnxJzailHeiF8am/1ZSi56GPvXfiUDluA8/OSDOv79
         Cxvw34xmp0S62ZKqj6sNF94EtHmiVGYpZJwJ71syQdnFjXgcSX3gkW5HbGfhz6281Qet
         Svmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447616; x=1798052416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=UWFNiIa5k4x0KtyLsyoAiHFEUoFKY20XXXPW2pFqPGd+A0PuHOhyMCwT2zceWfskiA
         pmTuCi3Rvs63dTfZNbvhbTWv29XFn1EmbXiHrENNXAbJcVVjMvgBRJyEM0PxMOcv+5X9
         T4WXHx0O67msTDLk9lSUXv7IXwqDtKjWi2FwWZ5gHv9uEaU0y94Ed8roJoEmj1zxHTvM
         AtQvICSS1YTczvuJyyrSFwcfqgeRy9Uzh2rpVo9R1J7cAajF/+R1ad8Fdvz44zAzCC5V
         emVDZx54ryoBgqrsw4Zp5AUL2JRSvzx42viSfcsOw4dJDbIb6td5VfWx29Kvo61o/aRK
         jIzw==
X-Forwarded-Encrypted: i=1; AL+hErHsegC6seRFNZAPqO41gaL97cajc5BKlzp5XT2Dw2oXIrGNFZZ4p7SOVAkLLwlIXqhJ11tOs9+NpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZawsJ8nHi+GmfZieO3RgqkkJzZyoLXWZO/NhXbxSyfIwvYw6A
	3pc7nlJsZou9CTBfXgi5McjolgrMcokenD/PIzuOVILsMgp9U8o4nz+nc4NN+sDfqZE=
X-Gm-Gg: AZFdTZdgwTYXxpKAEniBnIYR8MtOBgh9tPqEiyF3s4B6xZY6Q5SVMN6wYaHXSOUjI48
	iA5ZMBIwq5elafnok1sH03Q61xChw5O+enVKCvjBFfpPE7d5EVjsNzujDM/qlf+HsirfgmAOlL9
	D+nAHkead8l+qmRhdqoTcqdH7577MiqW7Abr4b0bQ75LYCUJqmeyRIZe9EnSQl0nLs5DDORpyEc
	S6Ab1QotTO62qPRbLr4iu3D8nANGd3sospqhKYCUWfnW2uSyVPZvCjGKeI8BLmlCTZSVMm6ckFz
	x5PZKviBmwj5YruySXIeGZQ0XhcI+6RgNAiWNQbBXWs6U3DE6Js+cHONnV8/HItbL1IqwBQxJP2
	1lASo3hLLKS9O9I1TJeY1gTWb//4QYIu4QciTzpKUd9aL8KbovraY4JpnLbvoL5B/qgPi2Fn/t4
	3A3XVdGbVJmnOsrkLIAn8WGnIjbaFcTVVDJB/m05jAiRPl7XNrRo08eOO+v8Cf2ugeAmzyrSEk+
	sNug9mkVIN8NaW2RLvSuhEmwB7+x5h4DOYWSXK+X9kwHA9vAzYIG9KeOST9XVpD2YBAqg1ITd9i
	iA05sakgMdX++LJ9wrI7ufTWfBt0mZm6GYE79Tq1N5yeWpFi4Zp4bB0QtWbwXCEygDZVkHLcCn2
	BdQ==
X-Received: by 2002:a05:6214:dc6:b0:924:4a58:456a with SMTP id 6a1803df08f44-9244a58458dmr5443566d6.39.1797447615550;
        Wed, 16 Dec 2026 11:00:15 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841f84sm24463936d6.33.2026.12.16.11.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:00:14 -0800 (PST)
Message-ID: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
Date: Wed, 16 Dec 2026 14:00:13 -0500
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
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
To: Jarkko Sakkinen <jarkko@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 13:46, Jarkko Sakkinen wrote:
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.

Some background on where the keys come from today. nvme-cli has a
daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
them from a KMS (over KMIP) or from systemd credentials. A systemd
credential can be bound to the TPM, including a PCR policy.

The plaintext is in user space for a short time in both cases. With your
proposal, nvme-keysd could load an encrypted blob instead, and only the
kernel would see the plaintext. That would help for locally stored keys.
With a KMS, the secret arrives in user space anyway.

I think this can be a follow-up: another way to create a dhchap key,
while the NVMe code still finds the key by its serial. Hannes, do you
agree?

Martin

