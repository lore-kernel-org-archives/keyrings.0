Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254581;
	b=0ZNQfjFE0LWBmqYa1cDgUHO/vQzNZOxaaI3IXFE7u9yrDTKDomsZIeAbXz6/jTjFkj6O
	 QZJSThDA2AUGMbHed8GAKMTJKaKR5SjMpWJkMzCaQbv2SteiyQb9PpL3U3h8HlTNNnWS/
	 nRSsjnDGXsFWzZNeMA1beffG/sXocUPsmdLvvKJwDoprmu+Dg61jHnHpETn/6YZjff/TY
	 LnIGhQu6Id0Dsh1DAjTDlfTQG2eEW4ZcZ7vkJ/BNL2xJxdAZu21VQFeyDw84kpNq2JkyF
	 UxTGtwtWZ5Y9vFXldADRgS24cpbrqnPgM1Kp6gPFUn9dZ9IZyeTE6Eftvb/JkpdcWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
	b=2WN9YSM2kb6vv1lKOmq7xHhXqPF3vOLAhzjG7aMXpDDef4Zh3BclqzqOPHOD1JotkInY
	 LYWww3YPEsGse8FPZSWS3nv6iYOI/JZPb1XwdxlRe3tYv89iTo3rAiVi4tJKr9hePNmh0
	 vVx1tTR2xIn8Qoy42QvAzkOxNOyNj+kERjfsFURUPGZTFp4ifmlKVSkKrbIy7Ue1Cw7nI
	 3mkJrfLMs7t5EK3Q5eDx3jreJwWnovIBEYr1vRccL+jlzTBfTjRJXOnzIlsyL6yRARE3b
	 hTeHsvbPVIM6+DirwY+iE7k3Th15qunZL4rbrGyINjLeIQJsCo/oKIDuc8DZhN4kSag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEXGUTQz;
	arc=none smtp.remote-ip=209.85.128.194
Received: from mail-yw1-f194.google.com (mail-yw1-f194.google.com [209.85.128.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C60F606A33C
	for <keyrings@vger.kernel.org>; Mon, 14 Dec 2026 13:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C60F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEXGUTQz
Received: by mail-yw1-f194.google.com with SMTP id 00721157ae682-8b51871c5c4so20736907b3.1
        for <keyrings@vger.kernel.org>; Mon, 14 Dec 2026 05:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254580; x=1797859380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=OEXGUTQzSPSKBpzPyCkgiPxV+/MRZKEzWwvfQ6QxxclW/5LlD7ubTb/6M/pzpORo/+
         yiQChjNhsVSQ0Tjv7lONGYvVAXnZGy7oQUym3emIGFZxF6n8ghKvOrftGzoKY0SG5Pvo
         oK/g0ebkte0K3qj2WTIGk0GXy8E3DbXopVXuYHkVq522PWPE1J2KfeN6lQm2GNZbHnR4
         wR7zBbgyFQCJ0ilh1xsbiqtTdHqIRoRvKgYEL2ZUgGyMzj8CSMNKnigb2bqIkfEC3vOM
         mjDBW6SI52DFXfyivT8VbS5GiCRvIMDthkchcXme2YfV8J5FgoZ6LRFrXQjrHOma8m4J
         MhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254580; x=1797859380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=wjLDx7STGaJMHuj4MXc9feoM9k4EPRlr4V+HG5yqcBIhInbp8xzU3zXUa8EWb71snt
         DZnoE8eCSVQ8S7grSFKGSXEEgx/Y4NDKd+mJyttOZC/zoI7WkRJSiirNWhtx4ZjwVf3B
         60tP/sksaTuiyQOVOisMXP99/qMd2cOICoFsRiVUoyGlQjqTlVqpM7O9pykjC8Qtt9Rx
         ZIik7UKUB0kDL2sZA1eRFyVfSM42zbI/5laxLJnROMCgl+JMWoUd2GmUSAOPLFmg0jCQ
         7CB1nX7a63D7d39QbWuKHJDNek4xHSPWoa5gOGOLBA9GwHCLhpjdly4puUuC1WSVCYT5
         nCNw==
X-Forwarded-Encrypted: i=1; AL+hErF+K0xuSeR6ErqVO3CIWPr0jSwpVxRImcOWuij6iA8hkUHdZKGWJR3UHjSACtBLrQQjn5RoOO9idw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9jI+0oggvPE5v90G8q1MoHAUO66jKYB6egUQxHG3WKWyT3OJy
	t11j67eGHFkaXoJGS5RVDmuCHqkFXvVJ6QpOcjXTkO+fQNAM+/3wZq8t
X-Gm-Gg: AZFdTZd4ssotRQm2WrczRkW/lzXOwyyH/G9q8nIDXHrOopPIqh1YRDzfAyFWaiiMyHS
	S9Jh7NQLKXUohXNrG6nRAyXkNAA7oodOYmVS/ewo+1oEOK3LwWkjFg46dOsYoyNZ53HBXKDVW1P
	/wpO5MDgcnB5tJB08hzfIb9ZoxzlZ2BMel0+qbiarfKBpZlgOXCt8SVOsncCaGE0A1ye+WqyFAG
	EheY6AfTVCg2SA/E6h9mqPoY6A1jDvGNLt90RySxzwXpZL5DN09CxwNrxktprnJ3opYHvx4AX73
	I6ucm6+WX1lk2t2rZDmlUnbE3Sd3C4qqODcOnpSwVFmkUN3VFhm7oY8rHz834l5rjXAuz0SgqfL
	A48jKTgCm8V/Lra2nCxIBpNawkbxGy1xU+N5uzwxLnGvx3/7oxHeoi9oHq0vH1X/o0ymnBVnJbF
	stRgXQrrVVy6GmkirpRzbLIQbiSDmidbEwh59l2flTMLlRRKiDpwrhBBMLQ7tUqruy2nQCcR08C
	9nqEMXACk8PYyFeD1HYRQMcjYOX4/kVpETjocORDTNdtWmogsEKjfcyfeAF7XedMHJD7sy+/ajJ
	jzZU6RODwN6MS1bxUPb2mXtY1W5yenApSxTa
X-Received: by 2002:a05:690c:4983:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b76f34a42amr32289867b3.15.1797254580429;
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b811ffasm25310257b3.16.2026.12.14.05.22.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Message-ID: <0590a2a4-eb7e-43db-a04c-3530e4ee1d20@gmail.com>
Date: Mon, 14 Dec 2026 08:22:59 -0500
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
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
 <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
 <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 07:57, Hannes Reinecke wrote:

> Yeah, that's the problem with the dhchap keys; host and target
> implementations have different lifetimes. For the host implementation
> the current model of using (and updating) keys by reference works
> nicely, but for the target implementation it doesn't:
> We can't update the per-controller keys, we can only update the
> host keys from which all controllers derive their keys.
> The only chance we have to get to the per-controller keys on the
> target side is via debugfs, and I'm not sure if we should do that
> for normal operations.
> So if have no good way of invalidating the generated keys for the
> target implementation, and we either risk of invalidating keys
> while they are still in use or not invalidate the generated keys,
> causing issues when lookup up these keys.

Hannes,

Thanks. For the host, please keep this model in v9: a reconnect
after "keyctl update" must use the new secret. If v9 adds a copy per
controller on the host, please take the copy at the start of each
authentication, not once at connect.

In my use case the storage side is a storage array with its own
NVMe stack, not necessarily nvmet. So the nvmet side is your call.

Regards,
Martin

> 
> Hmm. But maybe we can make the generated keys _not_ show up during
> lookup (ie disable the SEARCH attribute), then we can leave them
> as they are and wait for the last reference to drop.
> 
> Let me check.
> 
> Cheers,
> 
> Hannes

