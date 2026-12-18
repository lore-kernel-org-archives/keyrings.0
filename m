Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594869;
	b=xv5JG5WHg/UxQezzO4JdVpBskgJlbjzlnqeH082vFTi/05NfO8tPpD4spRWGu/9C1fjA
	 j9HcrsldlwfuUHrEPFQlZpZmaEs0JIPYTZb81/hHocK2iVgS1GMDBJAX8JoktVT0QZyx3
	 VuOP7YyUt/K9N++IDN3SKPMFIj+WP5Mn7Gj/Ja1eHFXINiut+45YzGQY+Gm8yS3yyaZTS
	 F5w+p+reza6XZ9UhhhP55eS3J4u+Uy49pbnnXR84AmNpfMiEoIwLmluT7KY/RcbHBVoED
	 vKzO3QtnaJhl6b6x2/4sGzvCDUkMcP688j1IDNIL0yMehhyEusc+7/uUCW0xG7lfLmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594869;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=Kf/n5gHa8io4Nl2Fk0WICYCzyJcMImXp2SmZ6y60fjIgvDmSOu/3eTUayFLtc/vw8yiq
	 d3LJxb8G0YMvM9b/dcmlgl2MrjvX8V8702e0ObA9HtpjTQgYzOi2p2rVzEyoDmWRe0vrQ
	 xW8SeqG2m/S3I0KVT3o1sGIQm71C0WxSddy9v6imgTRZTCzc4Wow4tj+APtZbcdN2uux8
	 c/O+rpLOD8BQ953cVoWqa1AnvqWxyn25keQVgWxfkr1e9ZBXyw3P3Tt73BqNaBiUCUDkc
	 PIjyxEgTntUx2aeRAD2R1nvwXeq7L4MYDG9sxV/+kBS7Pl58bnrz/PH/YK0/xaSonpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnZTsh3x;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c1Pcg1q9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnZTsh3x;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c1Pcg1q9;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC49606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 11:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnZTsh3x;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c1Pcg1q9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnZTsh3x;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c1Pcg1q9
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4F84D1F460;
	Fri, 18 Dec 2026 11:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594867; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=UnZTsh3x/y5d/fmESpbD5Sxf86DJHYPg+XPv1eMWV4ZjRMATKIVqG2+SXH7JEBFAq6jp5u
	O/A3ng3Jyx8ypVV+OKn4m3jJtgeADwSFG/7TRiRjY0xFIHzWzlu/SL23fiufPLRc4tTGfA
	cKA3y2k3bEN9xFleZVuOIVKAEepix+8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594867;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=c1Pcg1q982V38i6LlRrwEdvSAGL/ZQz+B9qQGXw5IOTOyRISvZAmS6MmEoB8/EUHR4ddeT
	4U1Y45YSytLP5sAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594867; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=UnZTsh3x/y5d/fmESpbD5Sxf86DJHYPg+XPv1eMWV4ZjRMATKIVqG2+SXH7JEBFAq6jp5u
	O/A3ng3Jyx8ypVV+OKn4m3jJtgeADwSFG/7TRiRjY0xFIHzWzlu/SL23fiufPLRc4tTGfA
	cKA3y2k3bEN9xFleZVuOIVKAEepix+8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594867;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=c1Pcg1q982V38i6LlRrwEdvSAGL/ZQz+B9qQGXw5IOTOyRISvZAmS6MmEoB8/EUHR4ddeT
	4U1Y45YSytLP5sAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 189321348F;
	Fri, 18 Dec 2026 11:54:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cK+RAvMeJWs0YQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 11:54:27 +0000
Message-ID: <14a167c7-9059-462c-b099-df6b0a3eb4a2@suse.de>
Date: Fri, 18 Dec 2026 12:54:26 +0100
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
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-10-12bb3090bc9a@kernel.org>
 <sashiko-outbox-277236@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277236@kernel.org>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/18/26 10:52 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvmet-auth: key_invalidate() in nvmet_auth_update_key()
>    breaks active ctrls
> - [Medium] nvme-keyring: nvme_dhchap_psk_create() logs uninitialized
>    keyref on error
> --
> 
> commit 07e572ee0405125c0972ee395c9a4be217c57e44
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: parse dhchap key from configfs attribute
> 
> This commit parses DH-HMAC-CHAP keys into struct key objects when written
> to configfs, holds shared references on controllers instead of re-parsing
> raw secrets, and removes the now unused nvme_auth_extract_key() helper.
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 6457ad2adfa0f..6339ac3731ced 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
>> @@ -19,53 +19,62 @@
>>   
>>   #include "nvmet.h"
>>   
>> +static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>> +				 struct key *new_key)
>> +{
>> +	struct key *old_key = NULL;
>> +
>> +	if (set_ctrl) {
>> +		if (host->dhchap_ctrl_key) {
>> +			old_key = host->dhchap_ctrl_key;
>> +			if (key_serial(old_key) == key_serial(new_key))
>> +				return;
>> +		}
>> +		host->dhchap_ctrl_key = key_get(new_key);
>> +	} else {
>> +		if (host->dhchap_key) {
>> +			old_key = host->dhchap_key;
>> +			if (key_serial(old_key) == key_serial(new_key))
>> +				return;
>> +		}
>> +		host->dhchap_key = key_get(new_key);
>> +	}
>> +	if (old_key) {
>> +		pr_debug("%s: invalidated %s key %08x\n", __func__,
>> +			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
>> +		key_invalidate(old_key);
>> +		key_put(old_key);
>> +	}
>> +}
> 
> [Severity: Medium]
> Does calling key_invalidate(old_key) here break active controllers that
> still share a reference to old_key?
> 
> nvmet_setup_auth() now shares host->dhchap_key and host->dhchap_ctrl_key
> with ctrl->host_key and ctrl->ctrl_key via key_get().  Once
> key_invalidate() sets KEY_FLAG_INVALIDATED during a configfs key rotation,
> any in-flight handshake or I/O queue authentication (where
> nvmet_execute_auth_send() does not refresh controller keys on qid > 0) hits
> nvme_auth_transform_key() -> nvme_dhchap_validate_key() -> key_validate(),
> which fails with -ENOKEY and triggers nvmet_ctrl_fatal_error().
> 
> This breaks the soft-state re-authentication behavior documented in
> nvmet_host_dhchap_key_store().  Since nvme_dhchap_psk_create() creates
> unlinked keys, key_put() already schedules garbage collection once the last
> reference is dropped, so dropping key_invalidate() here should suffice.
> 
I've dropped calls to key_invalidate() in the fixes for the previous patch.

> [ ... ]
> 
>> +	len = strcspn(secret, "\n");
>> +	key = nvme_dhchap_psk_create(secret, len);
>> +	if (IS_ERR(key)) {
>> +		pr_debug("%s: invalid key specification\n", __func__);
>> +		return PTR_ERR(key);
>>   	}
> 
> [Severity: Medium]
> Can nvme_dhchap_psk_create() read an uninitialized stack variable when a
> malformed key is written to configfs?
> 
> In commit "nvme-keyring: add 'dhchap' key type", nvme_dhchap_psk_create()
> declares keyref without initializing it and passes PTR_ERR(keyref) to
> pr_warn() on both error paths:
> 
> drivers/nvme/common/keytype-dhchap.c:nvme_dhchap_psk_create() {
> 	key_ref_t keyref;
> 	...
> 	if (IS_ERR(key)) {
> 		pr_warn("failed to create dhchap psk '%s', error %ld\n",
> 			description, PTR_ERR(keyref));
> 	...
> 	ret = key_instantiate_and_link(key, data, data_len, NULL, NULL);
> 	if (ret < 0) {
> 		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
> 			description, PTR_ERR(keyref));
> }
> 
> Writing an invalid key string to dhchap_key or dhchap_ctrl_key hits the
> key_instantiate_and_link() failure path, logging a bogus error number and
> leaking an uninitialized stack word to dmesg instead of logging
> PTR_ERR(key) and ret.
> 
Already fixed.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
