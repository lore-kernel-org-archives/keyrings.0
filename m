Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594396;
	b=cNdCBqd12m5eaLOhdOtsWQmAYrw2XMJgoflr81o+I5pJtkcIkr6VWS87eAmoXAUjkBKr
	 Hgow79hrusKUGlocawkl2Kb5XxI6c+9fwSI6pQvVHm/Swo3o6Ldm/c+QJkCbxozmYibM9
	 5VJE0PutFRLgKUgRJNsiwPdBkEDNXtxVB9Q6VNYO8DFEP4UQ3xvvwNII570lOkL5aRTaE
	 26ds4CZ3DOPc6Am7KXeb1C154BHpYVZvyXCEtQtKQDbKQxRTLgLjBeKGBxb+JXv8Nozw3
	 kxAWtXMM7koJswYhtnVcpDr+K7fIfyJZkqrSmSHlGXbiqwLT2nGoSfixIXuC97KC8pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
	b=4QJTBzAy994zDoa6Na9QrTsBb9e7tBCcrqtbf8fjt8gvUUV9CaRB5DLbcuVx8DhHixWv
	 +IWM0qfuT0vwlIKSVwHvK+yKFOxMe4F2QfnJ59GIzQ3hRWDm2VxnVnYrhxoIiRQKUsXUX
	 JM0o/tqFYiOUvCQn6rLu2OR3hZ8jDwAuIsVdILYFq+C8e3sqc3YdZ2XYuhC7cJkIKzoiA
	 VHMbFQztmsa3rca7PcIbTWong+vfziLBi6rYb/Cc9ezeIVvb/+w7brXmrlmh5Wr2QPUdu
	 HdFAQwbYoHwP6PyRFo+v9s4sruvNmrYE/9Xx7QBm38HAej/Vjwf3J9hYgxUWO93bXvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48283606A32F
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 11:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48283606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so5303887b3.1
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 03:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594394; x=1798199194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=Sjwe8X2r/ARQEV6aCE9I92BW3xFInjEic3uE60PD17nPOTHpdzEY/Lk2PKTuYCUlyy
         rup19yweMhhhoen89TpRk7s4SBlE0Al59NFyAfNekIDGA9LNNsYIR553fJADnkg7IRe0
         +o5E/oBjNDbpS4UKwFBRO8Vh54LRD3OoYg0yb+rij17Ty5bjQG8X6miz0eSs1lN0VFEJ
         axGulsz0/l78jDiyDVHvsbfImCKN8mwFBHXoqLfFts4BcWIF6H7vzsvVEQa22ydwUsxS
         2cvdFErH7J2kz4t3PVvKA1AOvxCXXpIq3pyFjZUQ3I/H08GNCbdi7XDM758FAWOJNIiy
         ddbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594394; x=1798199194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=ikvf+2OPDPLpQYveo1lskxZ3qY9sbbzT1/KV1AojQiSMdxov1pEyv3agOfFdt9LSMq
         1NrNhclBEWPg9SFpVv7SRvXITSAYH/c7OHjIroMmVbalW6KTsK2NR2F6D6667gRF/KPG
         QahvB5LtBVabMisBCC3Ce11CrkX6DEipPVEDzNwktJcFr9qnfl2sXr7dQaxbAFK1I4/D
         OISp3b2I+P+JxPyvQhyQiLI82B2tOFvmuvk2WR95AulKRwcPujwQZWyienAQcdqZ8Fk7
         yZRu5N3zou2dRn9jkRO0KVf1FDCGtvEeS2wXUzucq95BVlLh6oHDMxkA/DH/FKJXZT2Q
         xwSw==
X-Forwarded-Encrypted: i=1; AL+hErG6+nwcMxf9XMUT6j8PYGHpPsc71KFNtJOYj2cTC5wUr3+M2E0ghkDF+jBNk+F735WWz8LcZfMbeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlNOwSVjULP2StCdwKrjsbZepGK8r7WcGm9nBBvPW0bNYk5+M0
	hTlqtZpQUnWlN9jydUsoca9yD06AbKgDz/ab9tjXj4aNN4F5RZl0elkN
X-Gm-Gg: AZFdTZcwIB7edXReOVzcrK1yE4yczgdSIVIpAyQrg6HgZ40i81Np/IWLcnBBPv1iNlC
	InJ+2a+aS6/38Bgr9BTVozbDtQbPN7rkpAj1MhMuvYlRRdjd164nImN/QVZVrmT5/TIgoJoTqUp
	2MD3sSuJeuA9a5dkHihp/ONuvp+6acWlcZM5zrKsNk/9LaJjxQMR4lByPVwq4H9ZKEBaLf3QOzD
	Cvcrqy7w/ltjtSYNq0RTm2CJkYhczeZiYR949W5DvXbuOaWpco71ArwVcAsQQEKpH3EljuQLGnE
	bO++lEJLFvLR4WFRDOYTzE7lstTYxd6VLzhjMmsQK7X8sdhudYEHflzqkE4yVgVwurUFK+oIbE7
	e5r8kcI6GlVXuKo0idb1JBibWyXg0LBmFgypt+/CKibZDk5+Vhz53v0uGH1NsAgRdgMzd8/jYPl
	yOZ7u6/OZkhTskYeZmF1+Po+1EuiOSErVG/QI95ec0iXzoT6lvjAKPbYMOTEx0rnHjKN7ogFQaL
	q5ktPz6JGGDgf2P+cg1RDtKQ4a6PNN1z47elbNbabL+OCbb6f59g3Q28l0XUAAW9tl6t4XDxrCs
	V5uckeis8pgYp+3nlNkxiW4wo4GULoJa3TGM+biKnK4bo8zIjB1+bW7m
X-Received: by 2002:a05:690c:6893:b0:8b7:cc38:d3c9 with SMTP id 00721157ae682-8b7d8a3e031mr21053677b3.66.1797594394305;
        Fri, 18 Dec 2026 03:46:34 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462cf4sm53180827b3.26.2026.12.18.03.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:33 -0800 (PST)
Message-ID: <e3a7e0f0-f5b6-4783-b055-5be4a05d37bb@gmail.com>
Date: Fri, 18 Dec 2026 06:46:32 -0500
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
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
> 
> Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/host/sysfs.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret = dhchap_secret;
>  		host_key = ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> @@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
>  		struct nvme_dhchap_key *key, *ctrl_key;
>  		int ret;
> @@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_ctrl_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_ctrl_secret = dhchap_secret;
>  		ctrl_key = ctrl->ctrl_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->ctrl_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(ctrl_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> 

