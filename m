Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441910;
	b=ZPQg8I1CFCBIuZras6kWrs3sYqs154Yp6W3o3KCmXvRbFUSpkQDNlijJP1HuhnPwKfvj
	 pgFwDQfAiDYZCK8cqXqRAkkOwJNdABNFFFY8KPowTIFbh0iSCrB8MogeZNCF0mgqBGySv
	 d4pgsEBrU1hnUTsv88JDueqkpdBWGOHP+wEB+qFIOTKITz8pWzKwFHcX8tTJyfgraAgZh
	 TuwWGKWFgOrnghGEBkferXv5InxSgs9S1/nC85RobVfKInshcACdlR8qfkbtJqLYCVUvQ
	 JgVNigtDmpY6rEaAItSxGMW7AoFCDUTZGLu2oTUtkwVWnpmm0lKPLxhbU7apPzquzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
	b=sExSD/3+MutRrkjulPIY/qMj95Ewt9q1yvM+m/caXZKEKa8NfhPJHA47gwTQ3hctLe1X
	 arxmgxuK2im2NCyujn+fT0+DMPvA95aSGRNb7R7aTwQUhnmtG8HsGSaXJ4ob5Uu3N+29X
	 bHQT5DpQI3ugY5oAliyY4LdT1zo56k04O9i81hc6kNszu07RQM3idtQgF+G5tDJvqDw2p
	 uIrNaZyzM2lUPlnjLC0dufPpoA9W4AU4+fuluC1xGj/1xy6EzeUt22w5swDKZqEkI73Qo
	 LNG+DlKZqWauTr71YfQHtND1m5sxsHTMbn9K4n9A6nJZ0uB6da7F/hCGy3r62PeyisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ;
	arc=none smtp.remote-ip=74.125.230.138
Received: from mail-qv2-f10.google.com (mail-qv2-f10.google.com [74.125.230.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4A9606A322
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGko4grJ
Received: by mail-qv2-f10.google.com with SMTP id 6a1803df08f44-923e770686bso8785736d6.0
        for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 09:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441909; x=1798046709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=eGko4grJCfSxiOMkoFSNDH13lcuA57ETuO47lZTaTxKNVeyjzLjCOL0myqkdhckQXU
         8tD+SWDB6YdMQqMCXQc6wzQACnSjCnOX6vv2qRP/8imbJoA2pnRPpYhFkYoQLXvfppMQ
         DV670PtCwM2IoQ3bag9OI5w30SCkYjUaQZR2oy/6bwwgGasoTzMZiwNkzLzOAAW0Zm9z
         ZpfsYa2U3zPK1lwrJyuldH10zZbZTQejEPOOxptP49pvP+rK3lNNOqNalqogPHoqtkhu
         7ZuUD327yWoNv+sCHm9C6vr0qAfAnOogGEgJYwPQx1+osS9xpOJQwdmr+Q+nh5Eaxgco
         zz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441909; x=1798046709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=fUyItrMhb9sRJsvcnCV+/1LukAjHNlOXFY91oD9IbA2fGlCTZUA8qwtnj7ou6NAIqU
         9PY8+CytasmzAt5c+VhpeVqaSVHGzl+/Cz4Bo7oHJ2a1eOjlBFa9k3keCAR+x2AV8FZP
         r0kC8XNMcY9hAKAndpW+tqgpuH6VGEVzjGiJzsWaBzy1sAIknw/FD13kBIPUIQ45eD8P
         JqrGwFv3Rwk51YXFC5Whulzq3wxkQeYot2Qr9fEL4cTFQ8z6NQZwSy9n+dPFvOcz9d8U
         tPqEJi+nwSOAgxvO9ETmlh6tUZClD3moDAzz9YCtA2cvzgCgLv8chCHtIpHC+yBOP3R/
         tQWA==
X-Forwarded-Encrypted: i=1; AL+hErHjGUyjd5deAZfaL77FWWRR5TvWmMU5igbYr23gPo9xq2z97fqEcXQavk6AkQeIlSAsKoYkHLX1Ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQBLFa/QC6/gUCVolN4OOBzwgahxTuwNnuZBTMADsM5pLd+0Mp
	qX3pVJhMLS3rp8Ct0vU6j5jULZXv+oRfVTx79t8jjBP3vgZqXkQ5ztxx
X-Gm-Gg: AZFdTZf/IMNob529On9Hr/BLR9CoN2+5+MOw4YfcOA3LxKR1k6CWMTucMQRfhb8dEZq
	DmviLJlQ8NQpwJKMn2KQ+yLa+kKKnVmApuNxvEmkNsavW+/zwmxpeb7aVHypxgZgs4Ff8WwfpY9
	ebq+l+gmH3xy5LfegBhrNKUXVSPf+2T9tCAXAd3wuDIJfmE3xG2VaJp0Oo1lN7owwglEx6x+LvM
	wWOFNLSJI3IUZXE/wtpnbjyNkKfE0YEiA10p9xMyaYao7BXhAh4oGVjxSURJ7K3O29u4MDSmACv
	umVShlnnlbH12OvFIWKbPor6EpEeB78/oIeSm0EiMVz/1uZIYKsD1kvY1NB83nwmZ0dgdxhWHSP
	rpMYZy2qNM5s58jY5QPKk3iBihMymHi8A7ptypHuqcdzpZwLcPvUeT4LS2sBaWpvpjRWmSlD+MD
	TMQTD9D9A+jhw32MgN84eMUCYSPRAmYuMNlHwF53WHAEPS+xUOJCfbM+kZusEmecLPRv1DN94XV
	HsdWrP5qjNLbgOaSgk1E/XUoUw3G1o9j2nZTxFYEjNoV2MxJICfQRTSaGdW8eKFS/RUygBtS2Gm
	cewUpAzhFjjqhzHA77tkmdVg5bvq0pS+YGvqtQjiLGxNOxh+Q5AizX7jhTJI39yG24RCWLDSQdc
	pLw==
X-Received: by 2002:a05:6214:3f92:b0:921:d4bc:944b with SMTP id 6a1803df08f44-924358f2fe1mr54683256d6.43.1797441908784;
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3959sm23232496d6.10.2026.12.16.09.25.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Message-ID: <fa5decd2-ee3b-4591-abdb-036fb13cb077@gmail.com>
Date: Wed, 16 Dec 2026 12:25:06 -0500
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
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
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
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
 <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 12:13, Hannes Reinecke wrote:
> We need to fixup nvme-cli, though, as I've now added the 'kxchap_X'
> sysfs attributes, and dropped the possibility to write a key description
> into any of the attributes.

I can do the nvme-cli part, unless you already have plans for it.
libnvme already links .nvme to the session keyring and finds the key by
its name. It only needs to pass the serial in kxchap_host_key and
kxchap_ctrl_key.

I will skip v10 and test v11 when available.

Thanks,
Martin
