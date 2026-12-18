Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594367;
	b=P4KI4V+Wb/uTP6U8v4keC6g4VtAfZ0neqOaXlsumM8PRdbu1Lyfp0XVRoBFB5DMr+0g4
	 VITml3UMYPbAm4WdVAkbVbx7AzIgx3Vn9/Qut2pRKY+rHkMivibFOm9fhKykpT/B9e8pA
	 o/8h1zM5gV1pkg7pCbLGiwltOlzi4vDRI2wif9yImGwAlb6QZaPHyoAuPg5o+uqoTKpqU
	 UjAe5PFbE5Y+UldayUu7lok+Vx3KqGHLrowHCIQruuip4vXHLcQZEdik6p2mQo6ovueqA
	 sVzLfpUe4CWZpXClmOcoEf2GNjnPi1m9g1gQLvbqKdR7F2G7PZlALZ57R8MsS5kMElg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
	b=afo9yPavzbQoUjyLoKqjWhKnk4lBzuz00hbcoqYF04pfy7Xlxs0q6LoWwH6EZviwt7sl
	 SgF3Xve1unmduSNspFl6LY4Yom7t33WMnbvIb5vet56JGtD35F8Gmes6GVEIOcgJbsoF0
	 k9pGYWG0tvIrbaTJf7/31UYp0hXABQ/wOKnEGx/R0dyBTAWfhi0lBDx2+y0uuozXDLW2V
	 7ApBgGeCEBxEluTvCg8z+esne+BBEuebvTaBx/2lhr+p/IGq+k66CAIsZkfQaBpfkXEUQ
	 9mTObl62e7PADkEvkBryzeuTmrljhBZGIs+zayo+wABiQq91BvkBR6Wvg4c7vpsdXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7A0606A32F
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 11:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7A0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b507dc8215so2314967b3.1
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 03:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594365; x=1798199165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=fsPS6DYZSi8mQWnx5FHv+bDT7UYyktZKOQWHwSpFlz4i72hmW/kVI6Cx3kFj4GTbR/
         ZefxEi46SdGtCb+2Am1zGFAx+Ji2Ac6i/lKzAduQl+YuCKjp+TvvM4uvgVaqCROsYkSQ
         GfVsfzj8C+TpmZYGvjzC/U3uLeuQT9fyahkdghHh/KXi0y2kjEGPizzLMgrgt+3ZUfVu
         yiGRSia6hcww4qh0qtehgddWFfdF/CXxhlve21QsxcoMwJ6RtFr1ewM/Z31zAGnukf/F
         wVJqnVGp8oU0odxT9ci7W496Ec7bDGFnrze4318BeK+mACkDzK2kKipwmcGg0n93LBH2
         wudg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594365; x=1798199165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=QxuOUYC3X5AsCBiXzR3cdMrrizM00jI/jWMAH6xgR3FApiTniXC+2ErnqeaAPGw93l
         ReJDPUNoTP3kbOIglLKGti+tNsZQPrtvKuoHxGczs1Gg+RG7DiYto5Wi3H1XhjW4cNBE
         zXho5ODJgtMeBdVRLgjBmPXmzryoQYmKIfwK8JlbTuNeHhKCoIkBewYewawnvs2tPpm+
         8K6UdZa1cveZVEncRCCv4v+NEyHR7uHq9CSQsxuoQg6VDdwuc7bIvjA5dNgM4JScAUyG
         6CgjB2B6clC0TRUVoDwVWPSGMP6NgPGbLtkVSm+EaXoNu6CehrL3WvibptSodnlX2kSd
         Mxyg==
X-Forwarded-Encrypted: i=1; AL+hErHpbzdccAJzoNnNDIupf+Wh1+l1yBiNL3LEmpkjTDv6x97qDPiUphOwDLjbis8TCYiZMe8htMHgkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnL3O+Sf+R02HpBQX5vCUOVvOFjXQgkq0feZTonWH6BBEQ4a0k
	SwHbgBdaCJRdSFfogdLBfLJv6F4aDPGr11b2v4HTVKdAiD/kNLPVG8/T
X-Gm-Gg: AZFdTZdELcL2cM62zK0DrH+LBuKYhkk+XRlAYnnw8z1TSlEUdUEnalfY5wKt50Nz9I2
	61xcv10hQa7AT8A7iZb/iH08nRx4zvtiuej7kZJAPrQuEo2t2NELFkF5pgUKcAqJgPZdb0HKKyy
	u0WXHe4WfZ3Clnot1VKTnEk618k5YlxRCs1s9uTIYexR6BzHZpULRTqhwMPuLgu0cGlc7tb0Dro
	9aGFIWOVvK3tL+jj9iTvOWBzFFwQg2J0kooziQozQaE8KF2dFegpgMep9mx6K6XmNV1x7G7XXBC
	OuHXz7mJmOLhqtiRdmuLfac6M2lvIR8Q6rZgucq0Z0uucCGd9OOXQa0FudEYFudK0Lwob7uTNrw
	yktER8s2fsU+hDuom65MT1CbdjCiy5UzOa0OqNjSVsmkJrmTXeguGtyKFunHFl6F3/6EzTLuV6A
	oGhPCMNEJBO8G2e1/Pe+aUYHH47SLdMSm316+0pInBrlT0RokzUPH3s2IU4UHZ7El+eFb8oHOjS
	WmDpKPSxAGotWgFcR361dEEa+KpOsNmufSMPG+3B2QJaacqXsPO1+MW9M2P/E35X3KIxKCXWTa+
	AlN9FR/8mTZCGf2E9wx3U+WCn693SsQwc5M1YzCIY8zy4VXiDLnSGwf4zw==
X-Received: by 2002:a05:690c:78e:b0:8b0:f116:122c with SMTP id 00721157ae682-8b7f3ae89d4mr7454157b3.8.1797594364928;
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm27465667b3.4.2026.12.18.03.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Message-ID: <b6678338-15b7-4eef-9b7a-f3a8d5f52bf7@gmail.com>
Date: Fri, 18 Dec 2026 06:46:03 -0500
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
Subject: Re: [PATCH v10 02/11] nvme-keyring: use user_describe()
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
 <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/keyring.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
>  #include <keys/user-type.h>
>  #include <linux/nvme.h>
> @@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>  
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
>  	.instantiate    = generic_key_instantiate,
>  	.revoke         = user_revoke,
>  	.destroy        = user_destroy,
> -	.describe       = nvme_tls_psk_describe,
> +	.describe       = user_describe,
>  	.read           = user_read,
>  };
>  
> 

