Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430953;
	b=LUmgDs5W9hKsxJNb32cc3A6Yxjy3NNjgZXZvgnaXGRU7lkcfMs62HQ65Zrs2ZLDRV2yy
	 KtdOAKK0T/HvTdR1ouam1WgoOMjKosS+qysiRthqoML6rFq/v9G+ZbDGbimMJDC/VXFVa
	 d9amnGQroYdNNaY2mGcjiA5/1esiw1KHO8uoeI9XrS0mWiZVNzazsKG+A1/ymfSfwkwyI
	 olrxcnTS74bxBoODJ+bOuYjjIPb7tbuuVCmXKf86cOyFj6LOiwnhOKnkgWdG1ZX2cAZ28
	 mabH4htlltlTkkBvFfF5aaXCbEmk2DJbQUnEDrB9LR5jROIT/Mnx5TJxA+aFedzI1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430953;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=rh2l018THZ+AlIg6TnXRycckl6g9mg6xe5ns82XuBK0=;
	b=0qWTRRnAgCE9NQxD4cVgNd9HNOliaCyJVpEAqshDXKswEnDKH9w3f8rLNC1uJyCGSfSa
	 fBxnIBAw8PDu0vozqf2pmrF/VYfVpvPBTBBS3/DpwDyJx8VZiJd87DwfoZUYQOck4yZOc
	 avSxM8lUZ7mYVM8+vAnerVMFDkJ13XITI6IqtbyHghOispk3wKR7Dqcomg3uYm37z+aXq
	 ojrddr2Zd0uyWd1FnHtAINLfTSr9pXFOChOVtBb/qqiTbYTuGvXv1com5I/fD3rERVb+x
	 HILyvudfHGv9OwXwk8UTg6kcJohjwCNU/1VGpgA7Jsfq/yIrpoFc6kA4faR+WK+3kpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SaeZB24D;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Qvknyue;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SaeZB24D;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Qvknyue;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E49606A324
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 14:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E49606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SaeZB24D;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Qvknyue;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SaeZB24D;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Qvknyue
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BFB721FDB6;
	Wed, 16 Dec 2026 14:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797430950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rh2l018THZ+AlIg6TnXRycckl6g9mg6xe5ns82XuBK0=;
	b=SaeZB24DS0ez8CFxTo0U1aj7G+ZlmRUt2xBBWloRfVtlmIs+wjT7CcJd1xf8FcXx6BcYcb
	EDpvu7uKMr6MgVH0D5KFv7usmHpXRfUPmS2jdJeKEWR7/8BtRB20AAyOCKizzW0MiEep6V
	lhvNsDrf54Xb9DPa5TMnrlzde8cGzMw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797430950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rh2l018THZ+AlIg6TnXRycckl6g9mg6xe5ns82XuBK0=;
	b=1Qvknyueyfe7ZjQnIy+dkDvTWj32O+SesnYekwPi1Fa8OhLsDzpDQ93dbJ/8dkiF+eEjTm
	O2i8trqkcZ9uBaBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797430950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rh2l018THZ+AlIg6TnXRycckl6g9mg6xe5ns82XuBK0=;
	b=SaeZB24DS0ez8CFxTo0U1aj7G+ZlmRUt2xBBWloRfVtlmIs+wjT7CcJd1xf8FcXx6BcYcb
	EDpvu7uKMr6MgVH0D5KFv7usmHpXRfUPmS2jdJeKEWR7/8BtRB20AAyOCKizzW0MiEep6V
	lhvNsDrf54Xb9DPa5TMnrlzde8cGzMw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797430950;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rh2l018THZ+AlIg6TnXRycckl6g9mg6xe5ns82XuBK0=;
	b=1Qvknyueyfe7ZjQnIy+dkDvTWj32O+SesnYekwPi1Fa8OhLsDzpDQ93dbJ/8dkiF+eEjTm
	O2i8trqkcZ9uBaBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 640DA13512;
	Wed, 16 Dec 2026 14:22:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id us7hFqaeImvGHgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 14:22:30 +0000
Message-ID: <b23dcef9-643d-4f02-9f5e-acc1b17c6440@suse.de>
Date: Wed, 16 Dec 2026 15:22:30 +0100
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
Subject: Re: [PATCH v9 09/11] nvme: parse dhchap keys during option parsing
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-9-6fa48550137d@kernel.org>
 <sashiko-outbox-273008@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273008@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On 12/16/26 1:21 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme: nvme_auth_init_ctrl() discards ctrl_key validation
>    error code
> - [Low] nvme: nvme_dhchap_validate_key() kernel-doc documents inverted
>    return
> - [Low] nvme: sysfs-nvme omits kxchap hex format and dhchap_secret key
>    errors
> --
> 
> commit 68810fdab466fc2e91b0a545a14fd2019f474213
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: parse dhchap keys during option parsing
> 
> This commit parses DH-HMAC-CHAP secrets into 'dhchap' keys during fabrics
> option parsing, stores key references in nvmf_ctrl_options, and adds the
> kxchap_host_key and kxchap_ctrl_key sysfs attributes.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 1826df9161d24..764c181ba2c67 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -183,6 +183,24 @@ Description:
>>   		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>>   		for fabrics controllers.
>>   
>> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
>> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
>> +Date:		December 2026
>> +KernelVersion:	7.4
>> +Contact:	Hannes Reinecke <hare@suse.de>
>> +Description:
>> +		kxchap_host_key: Shows the key serial of the key containing
>> +		the DH-HMAC-CHAP secret for this controller.
>> +		Reading returns "none" if not set or an error code
>> +		if the key is invalidated.
>> +
>> +		kxchap_ctrl_key: Shows the key serial of the key containing
>> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
>> +		Same format as dhchap_key.
>> +
>> +		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>> +		for fabrics controllers.
> 
> [Severity: Low]
> Should this ABI entry specify that kxchap_host_key and kxchap_ctrl_key
> format the key serial as 8-digit lowercase hex without a 0x prefix?
> kxchap_host_key_show() and kxchap_ctrl_key_show() print the serial with
> "%08x\n", unlike the adjacent tls_key entry which explicitly notes hex
> formatting.
> 
Fixed up the description and added an '0x' format specifier.

> Also, dhchap_secret_show() and dhchap_ctrl_secret_show() now validate the
> key via nvme_dhchap_validate_key() and fail reads with a negative error
> code when the key is invalid, revoked, or expired, which is not yet
> documented in the dhchap_secret / dhchap_ctrl_secret ABI entry.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/keytype_dhchap.c
>> index 9faf54524027a..9f8dc6e804183 100644
>> --- a/drivers/nvme/common/keytype_dhchap.c
>> +++ b/drivers/nvme/common/keytype_dhchap.c
>> @@ -267,20 +267,27 @@ static struct key_type nvme_dhchap_psk_key_type = {
>>   	.read           = nvme_dhchap_psk_read,
>>   };
>>   
>> +/**
>> + * nvme_dhchap_validate_key - validate a DH-HMAC-CHAP key
>> + * @key: key to validate
>> + *
>> + * Checks if @key is safe to use and a valid DH-HMAC-CHAP key.
>> + * @key must be locked when calling this function.
>> + *
>> + * Returns: %true if @key is valid %false otherwise.
>> + */
>>   int nvme_dhchap_validate_key(struct key *key)
>>   {
>>   	int ret;
>>   
>>   	if (!key)
>>   		return -ENOKEY;
>> -	down_read(&key->sem);
>>   	if (key_is_negative(key))
>>   		ret = -EKEYREVOKED;
>>   	else
>>   		ret = key_validate(key);
>>   	if (!ret && key->type != &nvme_dhchap_psk_key_type)
>>   		ret = -EKEYREJECTED;
>> -	up_read(&key->sem);
>>   	return ret;
>>   }
> 
> [Severity: Low]
> Does the kernel-doc return description invert the actual return contract
> of nvme_dhchap_validate_key()?  The function returns 0 when @key is valid
> and a negative errno (-ENOKEY, -EKEYREVOKED, -EKEYEXPIRED, or
> -EKEYREJECTED) otherwise, which is the opposite of %true/%false in C.
> 
Fixed up the kernel doc.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
>> index ebb5031ca5c36..4ade36dbfacc5 100644
>> --- a/drivers/nvme/host/auth.c
>> +++ b/drivers/nvme/host/auth.c
> 
> [ ... ]
> 
>> +	host_key = key_get(ctrl->opts->dhchap_key);
>> +	down_read(&host_key->sem);
>> +	ret = nvme_dhchap_validate_key(host_key);
>> +	up_read(&host_key->sem);
>> +	if (ret) {
>> +		key_put(host_key);
>> +		pr_warn("dhchap host key %08x invalid\n",
>> +			key_serial(ctrl->opts->dhchap_key));
>>   		return ret;
>>   	}
>>   
>> -	ctrl->ctrl_key = nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
>> -				strlen(ctrl->opts->dhchap_ctrl_secret));
>> -	if (IS_ERR(ctrl->ctrl_key)) {
>> -		ret = PTR_ERR(ctrl->ctrl_key);
>> -		ctrl->ctrl_key = NULL;
>> -		goto err_free_dhchap_secret;
>> +	if (ctrl->opts->dhchap_ctrl_key) {
>> +		ctrl_key = key_get(ctrl->opts->dhchap_ctrl_key);
>> +		down_read(&ctrl_key->sem);
>> +		ret = nvme_dhchap_validate_key(ctrl_key);
>> +		up_read(&ctrl_key->sem);
>> +		if (ret) {
>> +			key_put(ctrl_key);
>> +			key_put(host_key);
>> +			pr_warn("dhchap ctrl key %08x invalid\n",
>> +				key_serial(ctrl->opts->dhchap_ctrl_key));
>> +			return -EKEYREVOKED;
>> +		}
>>   	}
> 
> [Severity: Medium]
> Is -EKEYREVOKED intentionally hardcoded here instead of returning ret?
> nvme_dhchap_validate_key() can return -EKEYREJECTED, -EKEYEXPIRED, or
> -ENOKEY in addition to -EKEYREVOKED, and the host_key check right above
> propagates ret directly to callers.
> 
Oversight. Fixed in the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
