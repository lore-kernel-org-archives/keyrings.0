Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604240;
	b=lYyJtI2xzJQuo0WWsg90FHpJaOTtb+7Oe4EgpKJC7O2JlX4IyFtMxSxYVbzJhWZ/SK84
	 3ZMjy+8NaZigN7adhjVMsoUDfHRwJbJbcJx/V/kuqWe0G6ksaXleWhQOgepQM4QjDRLvk
	 Qy9BWCYy6oYcmbgOI4t+MEzm1fmwTu7XMtwumnzqmk5/QLoP2HE8PIwElXY4LtRKHkRDU
	 5jf20DQHE3gYMtv0F437QU8HDjW5ne84WikdfaDGa91QpBXB4oPGrquUFk45WLg+KbZwY
	 EfSNW1R6vugBkS0mgDRFyEFLR+UTOu6v+Uyj2xTZ355bx3SbcRgHoIz3LWJ+pesW80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604240;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=0RMr3a33Qk0xHbw46SXIoEWGIBerlOB/xl3ZOMtPW8SIZE0oC+5jkXdM986XKmA9gWd/
	 E2njNTc9w0myTQxEclq/UNA8+AkHSdxIWR/icLVpzEZjwX3ff5okhovdvW9UDM1vtbJlw
	 f6VIk2ZuStiuY9hMmTTOaITgGWT+oryAamzjJCE/p9LDyj8/7YbJXZ6mkFpd01yjX3P++
	 N4qRRfAcaIwjyc1CkpjM2qMQXhK+i55pXT1g6I2R76R+sEqtGD3i2Cq2Cix4JJYSuJKA8
	 XbaQkG0LaP0a8sz4VD2kFpJOsOtcn1WUhYpolbIWKzJp2OcQSIOnHyBcHkRBsaeRIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+dOukwi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xZlMebOk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+dOukwi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xZlMebOk;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6586606A33A
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 14:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6586606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+dOukwi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xZlMebOk;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j+dOukwi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xZlMebOk
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 99E4121DA9;
	Fri, 18 Dec 2026 14:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797604237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=j+dOukwiW83rA/JLUM7TEgd8CW1NMjdhUbjnjM+s3nfFxb04u5/iAct/qW6aT6YlYSalHS
	UkMNxWlCBvf9WyJ+Lxk7qqvgA3Y2WTk0B9kqk30gFg7fRB3I2ainL2s9abqTXk9jHYif9X
	1f06cxL6cUaWwOv7K4zX/qcGlxBcX7Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797604237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=xZlMebOkbvGw3wFLdtyKCM4Th4qlHRgiVV0KdbplUVjQHZM322m+Lt4vTKUhHnSe32cxoV
	mNG/Rjzl5r5NR2CQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797604237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=j+dOukwiW83rA/JLUM7TEgd8CW1NMjdhUbjnjM+s3nfFxb04u5/iAct/qW6aT6YlYSalHS
	UkMNxWlCBvf9WyJ+Lxk7qqvgA3Y2WTk0B9kqk30gFg7fRB3I2ainL2s9abqTXk9jHYif9X
	1f06cxL6cUaWwOv7K4zX/qcGlxBcX7Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797604237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WdnN8qrq9mak9C2juj7UsjwwBU/TvUya2tndX1lvEPw=;
	b=xZlMebOkbvGw3wFLdtyKCM4Th4qlHRgiVV0KdbplUVjQHZM322m+Lt4vTKUhHnSe32cxoV
	mNG/Rjzl5r5NR2CQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 204CC134F4;
	Fri, 18 Dec 2026 14:30:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0NBRBI1DJWvEfAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 14:30:37 +0000
Message-ID: <227b9786-8034-4360-8711-1fac40df31a3@suse.de>
Date: Fri, 18 Dec 2026 15:30:36 +0100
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
Subject: Re: [PATCH v11 09/11] nvme: parse dhchap keys during option parsing
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-9-4f55c49de35a@kernel.org>
 <sashiko-outbox-277809@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277809@kernel.org>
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
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/18/26 2:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme: kxchap sysfs serial format diverges from sibling attrs and
>    ABI doc
> --
> 
> commit e523b27feb5cb7841b9c3bbf8f9c6181c25cac4f
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: parse dhchap keys during option parsing
> 
> This commit moves DH-HMAC-CHAP secret parsing into fabrics option parsing by
> creating a dhchap key stored in struct nvmf_ctrl_options, and adds
> kxchap_host_key and kxchap_ctrl_key sysfs attributes to expose the key
> serials.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 1826df9161d24..eb1cf2acf72f9 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -183,6 +184,25 @@ Description:
>>   		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>>   		for fabrics controllers.
>>   
>> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
>> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
>> +Date:		December 2026
>> +KernelVersion:	7.4
>> +Contact:	Hannes Reinecke <hare@suse.de>
>> +Description:
>> +		kxchap_host_key: Shows the key serial (in hexadecimal format)
>> +		of the key containing the DH-HMAC-CHAP secret for this controller.
>> +		Reading returns an empty string if not set or an error code
>> +		if the key is invalid.
>> +
>> +		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
>> +		of the key containing
>> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
>> +		Same format as dhchap_key.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 3239d402a443f..313ddce553154 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
> 
> [ ... ]
> 
>> +static ssize_t kxchap_host_key_show(struct device *dev,
>> +		struct device_attribute *attr, char *buf)
>> +{
>> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> +	struct key *key;
>> +	ssize_t count = 0, ret;
>> +
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	key = ctrl->host_key;
>> +	if (!key) {
>> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +		return 0;
>> +	}
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret)
>> +		count = sysfs_emit(buf, "0x%08x\n",
>> +				   key_serial(key));
>> +	up_read(&key->sem);
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	return ret < 0 ? ret : count;
>> +}
>> +static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
>> +
>> +static ssize_t kxchap_ctrl_key_show(struct device *dev,
>> +		struct device_attribute *attr, char *buf)
>> +{
>> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> +	struct key *key;
>> +	ssize_t count = 0, ret;
>> +
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	key = ctrl->ctrl_key;
>> +	if (!key) {
>> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +		return 0;
>> +	}
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret)
>> +		count = sysfs_emit(buf, "0x%08x\n",
>> +				   key_serial(key));
>> +	up_read(&key->sem);
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	return ret < 0 ? ret : count;
>> +}
> 
> [Severity: Low]
> Should kxchap_host_key and kxchap_ctrl_key match the format of tls_key and
> tls_configured_key, or document the 0x prefix explicitly?
> 
> Both kxchap_host_key_show() and kxchap_ctrl_key_show() emit "0x%08x\n",
> while sibling tls_key_show() and tls_configured_key_show() emit bare
> "%08x\n" matching /proc/keys.  Documentation/ABI/stable/sysfs-nvme does not
> mention the 0x prefix and refers to a non-existent dhchap_key attribute.
> 
> Later commit "nvme-auth: distinguish between generated and pre-provisioned
> keys" fixes the dhchap_key reference and adds store handlers using
> kstrtos32(buf, 0, &key_id), which relies on the 0x prefix under base 0, so
> documenting the 0x prefix in sysfs-nvme would avoid stable ABI ambiguity.
> 
Fixed with the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
