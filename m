Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511049;
	b=3S/scFqI8vduS8RyNI+wBzXtFGzHS+HQDvoSJKKqBTFy/xgHWmKdcNGP4eHvBX4yCfQt
	 TvyKhpwB70zeiJJeGxEtqv3Zs1evmYL3Uaf5cam2IlXcV8FfNgx3PsBybFaHKUCfsUjEp
	 MVfWQlfO37odVGH0AknE6HROgtuhpXQm6gjNdox/QJ4pCA4p/nzdYemDk4HK0ueFXt1bF
	 W4Nw1wN+aiF3TixoEM9jzA1SqaHvxHJkcUv/8Uu241NqQzSMA0ew/HS077+FhQgfe64pi
	 mt9UwFyfpIrhEaGjfZKYJwzuy4IMY+kvArUSLtRiHeo3BnrGOyYIBCf5FznPSiJXElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511049;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=4ty9s4MEHd/IFZaJ8UPr0WGXqyh1uK6EM/aQzZh5hcs=;
	b=Ile6EuXKut4OL45TYA8cQBgX5T3a94TEo9s/iPJfXevQe/ntXrds+cmuIJJTOE5HGUhD
	 Oyty6aTRKcWElRWaD5ru30cii7SZ4FC56qhkilBJDZoJQnS8V+yLAN2u9gmoMHlITTQkX
	 A76hjoj33GFxB43r32txxL32xs7NzNAKpqQYQ1ZreOL4lpMMHaBjGDIC3KBN4yIpfe04w
	 AyDz7LFHZvfrio8EmG0W0GhinwdhmTgu/KnWNc9m7w9CzEOjPXwb+kMLbGw3VccbCxYwr
	 RXhMd+/k4OmplE7UM9ZmAiIYqYmbVSuLWCDAESxoTJqgOYsor2o15VgjZNx22/jfHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=F7110vH0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UPARRUHI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ax0f67hr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="7hQK4/b7";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE28C606A329
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 12:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE28C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=F7110vH0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UPARRUHI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ax0f67hr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7hQK4/b7
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 92AA222138;
	Thu, 17 Dec 2026 12:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797511046; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ty9s4MEHd/IFZaJ8UPr0WGXqyh1uK6EM/aQzZh5hcs=;
	b=F7110vH0g5FACHp0sFOvUSKJ1SCG8Igbidnlf3YMrVWhQOIYdxElin/gy1f02jTByrP4Rn
	7eHLRJG28kBWZL151+Ao9SHAXMYY5+OuB7ncbwMJjpIBnHFbsa2ZVywDIdErDZ6VAuqgds
	uqF6CR1ybN5s94AsRLts3fyoKfICA1Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797511046;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ty9s4MEHd/IFZaJ8UPr0WGXqyh1uK6EM/aQzZh5hcs=;
	b=UPARRUHIik7w8etZmhrfgG1/F4ZhsTfHlCLkRRlK4egoiFjtI0GY/Vg/RBXt3ZeCFSC8i3
	/AwzdAfyKQXUN8Aw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797511045; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ty9s4MEHd/IFZaJ8UPr0WGXqyh1uK6EM/aQzZh5hcs=;
	b=ax0f67hr0hhY2HSJD7ktAqdqndlp0sgeuK2H3kc/vXHZJ3p5vOs97ElIv7CahmU9LNFygd
	m6v8p52NCPyiDdpj6xMF8yJJxfJBkwh6/8rJ3j+XVrQvVazeFL/cfBuGiwpTM99TR112qs
	Du5EnRGSZr8SfSFdRVYLNx+knTqctMI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797511045;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ty9s4MEHd/IFZaJ8UPr0WGXqyh1uK6EM/aQzZh5hcs=;
	b=7hQK4/b7uOi2bAb+zVaQB1Z+Vkye1sDrekwi/jEEVYSv6XtxkTQNhkcIjy3gY9wwA3ccUd
	CLZB6Nvr9B1CdnBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E597213408;
	Thu, 17 Dec 2026 12:37:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id iZWPM4TXI2trKAAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 12:37:24 +0000
Message-ID: <ab8c3c88-8fda-4b97-a18e-555f8ff8df20@suse.de>
Date: Thu, 17 Dec 2026 13:37:24 +0100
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
Subject: Re: [PATCH v10 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-10-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273539@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273539@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Score: -13.29
X-Spam-Flag: NO
X-Spam-Level: 

On 12/16/26 5:55 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] nvme-auth: NULL deref in user_read() on revoked DH-HMAC-CHAP
>    key
> --
> 
> commit 97a1a070e08f92e3a422149a3b7001f9bc210bfa
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: parse dhchap key from configfs attribute
> 
> This commit parses DH-HMAC-CHAP secrets into struct key objects when
> written to the host configfs attributes instead of storing raw secret
> strings and extracting keys during controller setup, and removes the now
> unused nvme_auth_extract_key() helper.
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 6457ad2adfa0f..6339ac3731ced 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
> 
> [ ... ]
> 
>> @@ -186,59 +192,48 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
>>   		goto out_unlock;
>>   	}
>>   
>> -	if (!host->dhchap_secret) {
>> +	if (!host->dhchap_key) {
>>   		pr_debug("No authentication provided\n");
>>   		goto out_unlock;
>>   	}
>> -
>> -	host_key = nvme_auth_extract_key(host->dhchap_secret,
>> -					 strlen(host->dhchap_secret));
>> -	if (IS_ERR(host_key)) {
>> +	host_key = key_get(host->dhchap_key);
>> +	down_read(&host_key->sem);
>> +	ret = nvme_dhchap_validate_key(host_key);
>> +	up_read(&host_key->sem);
>> +	if (ret) {
>> +		pr_warn("host key %08x invalid\n",
>> +			key_serial(host->dhchap_key));
>> +		key_put(host_key);
>>   		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
>>   		goto out_unlock;
>>   	}
> 
> [Severity: High]
> Can revoking host->dhchap_key after nvmet_setup_auth() trigger a NULL
> pointer dereference in user_read()?
> 
> nvmet_setup_auth() pins a reference to host->dhchap_key on ctrl->host_key
> and only validates it once during setup.  Because nvme_dhchap_psk_key_type
> uses user_revoke(), revoking the key via keyctl revoke sets
> KEY_FLAG_REVOKED and clears key->payload to NULL while leaving key->state
> positive.
> 
> When authentication later runs nvme_auth_transform_key(), it only checks
> key_is_negative(key) before calling user_read():
> 
> drivers/nvme/common/auth.c:nvme_auth_transform_key() {
>      ...
> 	down_read(&key->sem);
> 	if (key_is_negative(key)) {
> 		pr_warn("%s: key %08x invalid\n",
> 			__func__, key_serial(key));
> 		up_read(&key->sem);
> 		return -ENOKEY;
> 	}
> 	key_len = user_read(key, NULL, 0);
>      ...
> }
> 
> user_read() unconditionally dereferences user_key_payload_locked(key)
> without checking for NULL, crashing the kernel.  nvme_dhchap_psk_hash()
> likewise dereferences user_key_payload_locked(key) without a NULL check.
> 
> Checking nvme_dhchap_validate_key(key) under key->sem in
> nvme_auth_transform_key() would catch revoked keys before reading the
> payload.
> 
I have remove 'user_revoked()' for the next version.\\\\

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
